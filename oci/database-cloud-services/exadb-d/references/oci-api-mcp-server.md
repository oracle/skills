# ExaDB-D OCI API MCP Server Reference

## Purpose

Read this file when the user wants to inspect Oracle ExaDB-D (Exadata Database Service on Dedicated Infrastructure, also known as ExaCS) through `oracle/mcp oci-api-mcp-server`.

Use `list` and `get` for ExaDB-D inspection. Every operation path, including reads, requires actual help for that exact path from the active local MCP server before execution. A user-requested mutation also requires verified target scope. Shared-resource ancestry is checked using [validation.md](validation.md) for reads and mutations. Secret-bearing inputs additionally require the verified protected JSON workflow in [secret-handling.md](secret-handling.md). The server exposes OCI CLI commands, and its denylist may differ from the upstream source. The upstream denylist is reference material only: <https://github.com/oracle/mcp/blob/main/src/oci-api-mcp-server/oracle/oci_api_mcp_server/denylist>.

## Command-path availability and local denylist verification

Do not infer the local server's denylist or command availability from the public source or the installed OCI CLI. Before executing any requested operation, including a read, check its exact path against the active MCP server:

1. Identify the exact OCI CLI command path. Use `resource://oci-api-commands` and, if needed, `get_oci_command_help` on parent command paths to discover syntax. Parent help is for discovery only and does not pass the gate for a child operation. The exact path includes service, resource, and action (for example, `db cloud-exa-infra update`) and excludes flags and parameter values. Do not guess the path.
2. Call `get_oci_command_help` with only the exact command path. Judge the returned response content, not merely whether the tool call completed successfully.
3. If the returned error content contains the exact text `Command path is denied by denylist`, tell the user exactly:

   > The OCI API MCP server does not support this operation as of today.

   Also state that the local MCP server denied the command path by its denylist, then stop. Do not try another command path to bypass that denial.
4. Treat the command-allowance gate as passed only when the response content contains actual help for the exact command path, not an error message such as `Error: ...`.
5. If the response contains neither the denylist rejection nor actual help for the exact path, or the exact path is unclear, do not execute and do not claim the local server denied or does not support it. Resolve the path through MCP help or ask for the missing action/resource detail. Do not suggest server configuration changes or workarounds.
6. For a mutation, after the command-allowance gate passes, collect inputs and perform basic checks from current help: JSON syntax where used, required fields, types, and explicit format, length, character, or allowed-value rules. For secrets, apply [secret-handling.md](secret-handling.md): when the operation, secret input, and agent-side inspection are permitted and the execution route is verified, obtain the protected JSON file's path. The agent may read all supported operation-specific parameters from it and apply the basic checks without hardcoded password rules or echoing secret values. This reading exposes the contents to the agent context and file-read transcript. Leave service-side checks to OCI; missing local rules alone do not block execution.
7. For a mutation, use the effective non-secret identifiers from the validated inputs to apply [validation.md](validation.md) using MCP reads. Verify existing targets, creation parents, and both source and destination where relevant. Stop if the relevant ancestry is outside the supported hierarchy or cannot be verified; do not request identifiers again when they are already in the input file.
8. For a mutation, once basic input validation and the applicable command, ancestry, and secret-handling checks pass, run the user's requested operation with `run_oci_command`, using `--from-json file://...` for verified secret input. Do not add exhaustive service prechecks. A direct request to perform the mutation authorizes execution without duplicate confirmation; a conceptual question, hypothetical, or dry-run request does not. If required details are missing, ask only for non-secret details or the protected file path. Report execution failures as described below without secret values. Never run a raw OCI CLI command.

If `run_oci_command` reports a denylist rejection after the help gate passed, stop and report that execution was denied. Do not claim that the help check rejected it and do not retry with an alternate command.

## About oci-api-mcp-server

`oracle.oci-api-mcp-server` is a `stdio` MCP server that exposes OCI CLI access through MCP surfaces instead of direct shell commands.

- Every permitted OCI call must go through the MCP server.
- Use `run_oci_command` to execute a permitted read or a mutation that passed the local denylist, target-scope, and applicable secret-handling checks.
- Use `get_oci_command_help` to inspect the current syntax and check availability against the active local server for every exact command path, including reads and mutations. Parent help is discovery only.
- Use `resource://oci-api-commands` for service discovery.
- Never run `oci ...` directly in a shell.

At server startup, it selects one OCI profile from `OCI_CONFIG_PROFILE` or `DEFAULT`, and chooses authentication from that profile or `OCI_CLI_AUTH`. Profile and authentication are server-level settings, not per-call settings.

Therefore, never include `oci`, `--profile`, or `--auth` in a command string, and do not run `oci session authenticate` through this path.

## ExaDB-D scope

Use the following `db` command families in the supported ExaDB-D scope. The list identifies resource families, not guaranteed MCP availability: check each exact operation path with `get_oci_command_help` before execution. An initial shared database, DB Home, PDB, or backup `get` may be used to obtain parent identifiers before service membership is known; verify the resulting ancestry with [validation.md](validation.md) before classifying the resource as ExaDB-D or mutating it. For inspection, use these read commands:

- `db cloud-exa-infra list` and `get`
- `db cloud-vm-cluster list` and `get`
- `db db-home list` and `get`
- `db database list` and `get`
- `db pluggable-database list` and `get`
- `db backup list`, scoped to a database already verified as ExaDB-D
- `db backup get`, including an initial lookup of a supplied backup OCID to discover its source `database-id`; then verify that database's ancestry
- `db exascale-db-storage-vault list` and `get`

A compartment-wide `db database list` may discover candidates from multiple services; apply individual database gets and ancestry checks before including them in the ExaDB-D inventory. Use the supplied or already known compartment OCID without a separate IAM validation call.

For mutations, use the exact ExaDB-D command path returned by help and follow the local denylist, target-scope, and applicable secret-handling checks above. Never use `db exadb-vm-cluster`, ExaCC, or another database-service command family. Do not use non-ExaDB-D commands for compartments, identity, VCNs, subnets, route tables, security lists, gateways, DNS, or NSGs. Skip separate resource-existence or access validation for those inputs.

Treat Exascale DB Storage Vault as a separate resource family; do not infer a parent or child relationship to the Cloud Exadata Infrastructure / Cloud VM Cluster hierarchy without returned resource data establishing it.

## Required read workflow

1. Identify the request as `list`, `get`, `show`, `inspect`, or inventory. Treat `show` and `inspect` as `get` when an OCID is supplied; otherwise resolve with an allowed `list`.
2. Call `get_oci_command_help` for the exact `list` or `get` subcommand, unless the user only asks for a conceptual explanation. A denied path or a response without actual help is not executable; follow the command-path gate above.
3. Obtain scope using the matching section in [validation.md](validation.md): use database inventory and name resolution for database resources, and Exascale DB Storage Vault inventory and name resolution for vaults. Reuse known compartment OCIDs and derive scope from verified ExaDB-D parents where available. Ask only for missing information; do not guess OCIDs, regions, or parent resources.
4. Execute the permitted read through `run_oci_command` and apply [validation.md](validation.md) to establish shared-resource ancestry.
5. Present the returned data clearly, including regional grouping when relevant. Label shared resources as ExaDB-D only when their ancestry is verified; otherwise explain what could not be verified. Never echo passwords, wallet secrets, private keys, or tokens returned in data or errors; follow [secret-handling.md](secret-handling.md#reporting-and-failures) if a secret is exposed.

For mutations, use the separate local denylist-gated workflow above. The exact command-help and availability gate also applies to reads.

For a regional operation, require an explicit region; never silently use the profile region. Resolve an unambiguous user-provided region name to its canonical identifier using authoritative region information; ask only when missing or ambiguous. For `all regions`, require the user's explicit region list or use a separate region/identity skill if one is available. Do not use a non-ExaDB-D command to discover regions.

## Resource hierarchy and read resolution

Use this hierarchy to scope inventory and resolve parent resources:

```text
compartment
  -> cloud-exa-infra
    -> cloud-vm-cluster
      -> db-home
        -> database / CDB
          -> pluggable-database / PDB
```

For a shared-resource OCID, use the exact allowed `get` command to inspect the resource and follow [validation.md](validation.md) to verify its service ancestry. A successful shared-resource `get` alone does not establish ExaDB-D membership. For an individual name, resolve candidates in the requested scope and verify ancestry. Use a unique verified match after complete resolution; present multiple matches with identifying details and ask the user to choose. Incomplete results do not establish uniqueness. For a storage vault OCID or name, use the dedicated Exascale DB Storage Vault procedure in [validation.md](validation.md); do not infer an ancestry link to the hierarchy above.

Follow [database inventory and name resolution](validation.md#database-inventory-and-name-resolution): compartment inventory uses the compartment OCID to list database candidates, then gets each database and traces ancestry; cluster inventory gets the Cloud VM Cluster, derives its compartment, then lists databases filtered by both identifiers. An inventory request covers all matching resources without individual selection. For PDB inventory, verify all CDBs covered by the request, then list PDBs under each. Reuse verified parent relationships, and disclose partial coverage when discovery or verification fails.

## Command patterns

Always confirm the exact arguments with current command help before execution. These are base command patterns, not a substitute for help; they intentionally omit pagination options. Add `--all` only when help for that exact `list` command explicitly lists it. If it is not listed, omit it and use the documented page argument with each returned next-page token. Secret-bearing operations use the protected-file pattern in [secret-handling.md](secret-handling.md#construct-and-execute-the-mcp-call); never place secret values in command text.

### Cloud Exadata Infrastructure

```text
db cloud-exa-infra list --compartment-id <compartment_ocid> --region <region>
db cloud-exa-infra get --cloud-exa-infra-id <ocid> --region <region>
```

### Cloud VM Cluster

```text
db cloud-vm-cluster list --compartment-id <compartment_ocid> --region <region>
db cloud-vm-cluster get --cloud-vm-cluster-id <ocid> --region <region>
```

### DB Home

```text
db db-home list --compartment-id <compartment_ocid> --vm-cluster-id <vm_cluster_ocid> --region <region>
db db-home get --db-home-id <ocid> --region <region>
```

### Database / CDB

```text
db database list --compartment-id <compartment_ocid> --region <region>
db database list --compartment-id <compartment_ocid> --vm-cluster-id <vm_cluster_ocid> --region <region>
db database get --database-id <ocid> --region <region>
```

### Pluggable Database / PDB

```text
db pluggable-database list --database-id <database_ocid> --region <region>
db pluggable-database get --pluggable-database-id <ocid> --region <region>
```

### Exascale DB Storage Vault

```text
db exascale-db-storage-vault list --compartment-id <compartment_ocid> --region <region>
db exascale-db-storage-vault get --exascale-db-storage-vault-id <ocid> --region <region>
```

For complete inventory, get help for the exact `list` command. Use `--all` only when that help explicitly lists it. Otherwise, omit `--all` and follow each returned next-page token with the page argument documented by that help until no next-page token is returned. If help or the response does not expose enough information to continue, report the inventory as partial; do not claim complete coverage.

## Error handling

Use the returned error code and sanitized message to choose the response below; an HTTP status alone does not establish the cause. Interpret OCI service errors using the [OCI API error definitions](https://docs.oracle.com/en-us/iaas/Content/API/References/apierrors.htm). If the response does not identify the cause, report that uncertainty instead of assigning one.

- **Confirmed denylist rejection:** When the returned error content from `get_oci_command_help` contains `Command path is denied by denylist`, state that the operation is denied by the local MCP server denylist and use the exact unsupported-operation message above. Do not retry with another command path or a direct shell command.
- **Actual help text for the exact path:** The local denylist did not reject the path at the time of the help check. For a read, continue only with the requested scope and applicable validation. For a mutation, verify target scope using [validation.md](validation.md), apply [secret-handling.md](secret-handling.md) to any secret inputs, and execute only if the user asked for it and all applicable checks pass.
- **Prohibited secret input or agent inspection, or unverified execution handling:** Stop the affected operation and explain the specific restriction or missing verification. Do not ask for plaintext secrets in chat or use a file as a bypass.
- **Secret disclosed in OCI execution output or errors:** Stop and follow [secret-handling.md](secret-handling.md#reporting-and-failures); never repeat the value or retry with debug logging. The authorized file read for agent-side validation is a separate, disclosed exposure.
- **Unverified or out-of-scope ancestry:** Follow [validation.md](validation.md#unresolved-or-unsupported-ancestry). Do not label the target as ExaDB-D or execute a mutation. A failed lookup is not proof of another database service or a denylist rejection.
- **Other command-help response content:** An `Error: ...` response or unrelated error from help does not confirm denial or permission. Resolve the path or report that local allowance could not be confirmed; do not execute yet.
- **Execution-time denylist rejection:** Stop and report that execution was denied. Do not say the help check rejected the path, and do not retry with an alternate command.
- **Unexpected argument, missing parameter, or invalid input:** Follow [parameter error recovery](#parameter-error-recovery), distinguishing command-construction mistakes from errors in conversational or file inputs.
- **OCI/CLI execution failure:** Report the attempted operation, sanitized error code and message, available request/work-request ID, and a next step supported by the response. Do not invent a cause or offending field. If execution was accepted, report its actual lifecycle status; if a timeout or lost response leaves the outcome unknown, say so and use permitted status reads where possible instead of blindly resubmitting. See [reporting and failures](secret-handling.md#reporting-and-failures).
- **Authentication failure (`NotAuthenticated` or an explicit credential-expiry error):** Report that authentication failed. Say credentials expired only when the response explicitly establishes expiry; otherwise report the supplied reason or that the cause is unresolved. Direct the user to check the MCP server's authentication setup and renew credentials only when indicated. Do not override the server's profile or authentication in a command.
- **Authorization failure (`NotAuthorized`):** Report that the caller lacks permission for the requested operation or field, as identified by the response. Ask the user to verify the required access for that target and scope; do not claim the credentials are invalid or expired.
- **Access-or-existence ambiguity (`NotAuthorizedOrNotFound`, `RelatedResourceNotAuthorizedOrNotFound`, or equivalent wording):** Explain that the resource may be missing or the caller may lack access, and that this response does not distinguish the two. Ask the user to verify the identifier, region/scope, and access. Do not assert that the OCID is wrong, the resource is absent, or credentials need renewal.
- **Other not-found response:** Report the exact code and sanitized message. Check the identifier, region, scope, or command path indicated by the error using permitted reads or help; ask for corrected input only when evidence identifies an input problem. Do not infer parent resources or conflate an unsupported endpoint with a missing database resource.
- **Region/service unavailable:** Report the failing region and continue with other explicitly requested regions unless the user asked to stop.

### Parameter error recovery

Read help for the exact permitted command. Report the offending parameter and documented requirement when the response identifies them, without quoting secret values. If the response does not identify an offending field, say so; do not guess which value the user should change.

| Where the error is | Recovery |
| --- | --- |
| Agent-constructed command syntax, or an omitted value already supplied | Correct the command using current help and the existing inputs. Preserve the requested operation, target, and values; do not ask the user to repeat known inputs or edit a valid file. |
| Missing or invalid non-secret input supplied through conversation | Ask only for the missing value or necessary correction. Do not require a JSON file solely to fix a non-secret input. |
| Syntax, key, or value inside the supplied JSON file | Ask the user to correct that file; for protected JSON, make the correction privately. Reread and revalidate the file after the correction without reproducing secrets. |

If a required secret is missing and no protected file exists, follow [secret-handling.md](secret-handling.md) before requesting a file path. Never request a secret in chat, insert it into the command, or drop a requested parameter to evade an error. If correcting the request would change its intended operation, target, or behavior, obtain the missing user decision first.

After a correction, revalidate the effective inputs and, before retrying a mutation, affected ancestry. Retry at most once, only after a definite rejection of the previous request and when all applicable command, ancestry, and secret-handling checks pass. If the corrected attempt fails, report the failure and supported next step, then stop. An accepted request, timeout, or lost response must follow the execution-status guidance above rather than this retry path.

## Correct call examples

```json
{
  "tool": "get_oci_command_help",
  "arguments": { "command": "db cloud-vm-cluster list" }
}
```

```json
{
  "tool": "run_oci_command",
  "arguments": {
    "command": "db cloud-vm-cluster list --compartment-id ocid1.compartment.oc1..xyz --region us-ashburn-1"
  }
}
```

```json
{
  "tool": "run_oci_command",
  "arguments": {
    "command": "db database get --database-id ocid1.database.oc1..xyz --region us-ashburn-1"
  }
}
```
