---
name: exadb-d
description: Inspect and manage Oracle ExaDB-D (Exadata Database Service on Dedicated Infrastructure, also known as ExaCS) through the OCI API MCP server. Check exact command help against the active local server for every operation, including reads. Verify resource ancestry for shared database resources and target scope for mutations before execution through MCP.
---

# ExaDB-D

## Overview

`ExaDB-D` and `ExaCS` refer to the same OCI dedicated Exadata service throughout this skill. This skill supports the Cloud Exadata Infrastructure / Cloud VM Cluster hierarchy below and Exascale DB Storage Vault resources. Use `list` and `get` for inspection. Every operation, including reads, requires actual help for its exact command path from the active local MCP server before execution. A mutation also requires verified target scope; command allowance alone does not establish service membership. Secret-bearing operations require the verified protected-file workflow below. The server's denylist may differ from the public source.

The upstream MCP server denylist is a reference only; it does not establish what the user's local server blocks:

<https://github.com/oracle/mcp/blob/main/src/oci-api-mcp-server/oracle/oci_api_mcp_server/denylist>

## Service defaults

When this skill is active:

- Treat generic OCI database, database/CDB, PDB, DB Home, Cloud VM Cluster, VM Cluster, Cloud Exadata Infrastructure, and Exa infrastructure requests as ExaDB-D unless the user explicitly names another OCI database service. This selects the intended workflow; it does not prove that a supplied OCID belongs to ExaDB-D.
- Treat `database` as the ExaDB-D CDB layer and `pluggable database` or `PDB` as a child of a specific ExaDB-D database/CDB.
- Treat an Exascale DB Storage Vault as a distinct ExaDB-D resource family handled by `db exascale-db-storage-vault`; do not infer its relationship to the Cloud Exadata Infrastructure / Cloud VM Cluster hierarchy unless returned resource data establishes it.
- Keep this skill scoped to ExaDB-D resources only. Do not use it for identity, networking, DNS, or other non-ExaDB-D resources.
- Use the supported `db` command families and verify target ancestry as described below. Never use ExaDB-XS (`db exadb-vm-cluster`), ExaCC, or another database-service command family.

## Operation gate

Before collecting inputs, checking command help, or calling the MCP server, classify the requested operation.

Before executing any OCI operation, including `list` and `get`, identify its exact command path and call `get_oci_command_help` with that path only. Parent-command help is for discovery and does not establish that a child path is available. Help from an installed OCI CLI, public documentation, or a sibling operation does not establish support in the active MCP server. Continue only when the returned content contains actual help for the exact path. If it contains `Command path is denied by denylist`, use the exact response described below and stop; if it contains another error or no actual help, do not execute and do not claim the path is denied or unsupported.

### Supported operations

- list, get, show, inspect, inventory

`show` and `inspect` mean `get` when an OCID is supplied; otherwise use a permitted `list` flow to resolve the resource.

### Mutating operations

Create, provision, build, add, update, patch, scale, move, remove, delete, and other ExaDB-D mutations must pass the active local server's denylist check before execution.

1. Identify the exact OCI CLI command path for the requested operation. Use `resource://oci-api-commands` and, if needed, `get_oci_command_help` on parent command paths to discover its syntax. Parent help is for discovery only; it does not pass the denylist gate for a child operation. The exact path includes the service, resource, and action (for example, `db cloud-exa-infra update`) and excludes flags and parameter values. Do not guess the path or collect mutation parameters yet.
2. Call `get_oci_command_help` with only the exact command path. Judge the returned response content, not merely whether the tool call completed successfully. Do not use the public GitHub denylist as evidence about the local server.
3. If the returned error content contains the exact text `Command path is denied by denylist`, tell the user exactly:

   > The OCI API MCP server does not support this operation as of today.

   Also state that the local MCP server denied the command path by its denylist, then stop. Do not try another command path to bypass that denial.
4. Treat the command-allowance check as passed only when the response content contains actual help for the exact command path, not an error message such as `Error: ...`.
5. If the response contains neither the denylist rejection nor actual help for the exact path, or the exact path remains unclear, do not execute the mutation and do not claim it is denied or unsupported by the local server. Resolve the command path through MCP help or ask the user for the missing action/resource detail. Do not suggest server configuration changes or workarounds.
6. After the command-allowance check passes, collect inputs and perform basic validation using the exact command's current help: valid JSON where used, required fields, data types, and explicit format, length, character, or value constraints. Collect non-secret values in conversation or obtain the operation's parameters together in a protected JSON file. If secrets are involved, apply [references/secret-handling.md](references/secret-handling.md): only when secret input and agent-side inspection are permitted and the execution route is verified, ask for the file's absolute path. The agent may read it and apply these basic checks without hardcoded password rules or echoing secrets. Correct known input errors or missing required details; leave service-side validation to OCI and do not block merely because help omits a local rule for it.
7. Use the effective non-secret target identifiers and scope from the validated inputs to apply [references/validation.md](references/validation.md). Verify existing targets, or the existing destination parent for creation, using MCP reads. For operations involving source and destination resources, verify both. Do not ask again for identifiers already available in the input file. Stop if the relevant ancestry is outside the supported hierarchy or cannot be verified.
8. Once basic input validation and the applicable command, ancestry, and secret-handling checks pass, execute the user's requested operation through `run_oci_command`; do not add exhaustive service prechecks. A direct request to perform the mutation authorizes execution without duplicate confirmation; a conceptual question, hypothetical, or request for a dry run does not. If required details are missing, ask only for non-secret details or the protected file path. Never run a raw OCI CLI command. If execution fails, follow [error handling](references/oci-api-mcp-server.md#error-handling) to report the operation, sanitized error, and evidence-supported next step without secret values. If `run_oci_command` returns a denylist rejection, report that execution was denied and stop; do not retry another command path or say that the help check rejected it.

## Secret handling

The agent may read a user-provided protected JSON input file, including secret values, to validate its parameters against current command help. This exposes those values to the agent's context and file-read tool transcript; do not claim that the workflow keeps secrets out of all tool responses.

Never request plaintext secrets in chat or reproduce passwords, wallet secrets, private keys, or tokens in user-facing answers, command text, tool arguments, generated scripts, or execution logs, including encoded copies. Report field names and validation issues without quoting their values. Pass the protected file to the existing MCP tool using `--from-json file://...`; never expand its contents into the command string. Follow [references/secret-handling.md](references/secret-handling.md) to verify that execution logs and `run_oci_command` responses do not disclose secrets. Do not use file input to bypass a command or secret-input restriction. An unused optional secret does not require a file.

## Read workflow

1. Read [references/oci-api-mcp-server.md](references/oci-api-mcp-server.md).
2. Identify the target ExaDB-D resource and the permitted read operation.
3. Call `get_oci_command_help` for the exact `list` or `get` subcommand unless the user only asks for a conceptual explanation. If the exact path is denied or the response does not contain actual help for it, follow the operation gate above and do not execute the read.
4. Obtain the requested scope using the matching inventory and name-resolution section in [validation.md](references/validation.md): use database inventory for database resources and Exascale DB Storage Vault inventory for vaults. Ask only for missing scope that cannot be obtained from the request, current context, or returned parent identifiers. Never invent OCIDs, names, regions, or parent resources.
5. Execute only the allowed command through the OCI API MCP server. Apply [references/validation.md](references/validation.md) to verify ancestry before reporting a shared resource as ExaDB-D; an initial shared-resource `get` is permitted to obtain its parent identifiers.
6. Report the returned information clearly, including regional grouping when relevant.

All OCI calls must go through the MCP server. Never run a raw `oci` command in a shell, and never send `oci`, `--profile`, or `--auth` in the MCP command string.

## Resource hierarchy

Use this hierarchy to resolve and inventory ExaDB-D resources:

```text
compartment
  -> cloud-exa-infra
    -> cloud-vm-cluster
      -> db-home
        -> database / CDB
          -> pluggable-database / PDB
```

Exascale DB Storage Vault is a separate resource family. Do not assume it is a child or parent of a resource in this hierarchy unless returned resource data establishes that relationship.

For a supplied OCID of a shared database, DB Home, PDB, or backup resource, use the matching permitted `get` command, then verify its ancestry as described in [references/validation.md](references/validation.md). A successful `db database get`, `db db-home get`, `db pluggable-database get`, or `db backup get` identifies a shared resource type, not its database service. An initial backup read may discover its source database before that database's service is known. For an individual name, resolve candidates in the requested scope and verify their service membership. Use a unique verified match; if multiple matches remain, show identifying details and ask the user to choose. Incomplete lookup results do not establish uniqueness.

For compartment database inventory, obtain the compartment OCID if missing, list databases in that compartment and region, and get each database individually to trace its ancestry. Consolidate only verified ExaDB-D databases. For cluster database inventory, get and verify the Cloud VM Cluster, derive its `compartment-id`, and list databases with both compartment and VM cluster filters. Follow [the full inventory procedure](references/validation.md#database-inventory-and-name-resolution), including pagination and partial-result reporting; an explicit inventory request does not require selecting individual clusters or databases.

For PDB inventory, resolve and verify the database/CDB scope first, then list PDBs under every CDB covered by the request. Reuse established parent relationships; distinguish a request covering all matching resources from an ambiguous individual target.

## Scope rules

- Require an explicit region for regional requests; never default to the profile region. Resolve an unambiguous user-provided region name to its canonical identifier using authoritative region information; ask only when the region is missing or ambiguous.
- For `all regions`, require the user’s explicit region list or use an available region/identity skill. Do not use non-ExaDB-D discovery commands to find regions.
- Use the compartment OCID and parent OCID(s) required by current help, reusing identifiers returned by verified ExaDB-D parent reads. Do not ask the user to repeat a compartment returned by the requested cluster.
- Treat compartment and other non-ExaDB-D identifiers as inputs without separate resource-existence or access validation. If only a non-ExaDB-D resource name is available and its OCID is not known, request the concrete OCID; do not add non-ExaDB-D reads or require another validation workflow.
- Do not use direct reads to infer local denylist behavior or command availability for any operation; check each exact path with `get_oci_command_help`.

## Reference map

### `references/oci-api-mcp-server.md`

Read this file for the skill's operation scope, local denylist handling, command construction, hierarchy traversal, and list/get examples.

### `references/validation.md`

Use this reference to resolve compartment and cluster inventory scope, disambiguate individual names, and verify resource ancestry for reads and, after the command-allowance check succeeds, mutations. It also covers creation parents and unresolved or out-of-scope ancestry.

### `references/secret-handling.md`

Read this reference when required or optional inputs contain secrets. It covers complete JSON input, agent-side validation using current command help, the resulting context exposure, and constraints on execution and reporting.
