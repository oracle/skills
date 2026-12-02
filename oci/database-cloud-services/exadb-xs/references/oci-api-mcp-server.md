# ExaDB-XS OCI API MCP Server Reference

## Table of Contents

- [Purpose](#purpose)
- [About oci-api-mcp-server](#about-oci-api-mcp-server)
- [Workflow Highlights](#workflow-highlights)
- [Server Surfaces](#server-surfaces)
- [Absolute Rules](#absolute-rules)
- [MCP Server Contract](#mcp-server-contract)
- [Compartment Operations](#compartment-operations)
- [Scoping Rules](#scoping-rules)
- [Resolution Order](#resolution-order)
- [Service Context](#service-context)
- [IAM Prerequisites](#iam-prerequisites)
- [Resource Hierarchy And Existing-Resource Resolution](#resource-hierarchy-and-existing-resource-resolution)
- [Region Handling](#region-handling)
- [Resource Resolution Patterns](#resource-resolution-patterns)
- [List And Read Operations Usually Need Scope](#list-and-read-operations-usually-need-scope)
- [Read-only Boundary](#read-only-boundary)
- [Error Handling](#error-handling)
- [Common Pitfalls](#common-pitfalls)
- [Correct And Incorrect Command Examples](#correct-and-incorrect-command-examples)
- [Sources](#sources)

## Purpose

Read this file for direct read-only ExaDB-XS list, get, inspect, and inventory workflows through `oracle/mcp oci-api-mcp-server`. Every executed OCI call must use this MCP server; do not run `oci ...` in a shell on this path. User-facing command examples may show the complete `oci ...` form.

Use this workflow when the request explicitly names ExaDB-XS or verified resource ancestry establishes it. An Exascale DB Storage Vault is not by itself XS-specific; verify its associations as described in `references/validation.md`. Generic OCI database, DB home, CDB, PDB, or VM cluster requests require explicit service context or verified ancestry; if neither establishes the service, ask which database service the user means.

## About oci-api-mcp-server

`oracle.oci-api-mcp-server` exposes OCI CLI access through MCP.

- Use `run_oci_command` to execute OCI command text.
- Use `get_oci_command_help` to inspect current syntax before fragile commands.
- Use `resource://oci-api-commands` for command-family discovery.
- For user-facing shell examples, show the complete `oci ...` command. For `run_oci_command`, pass only the text after `oci`; never send `oci`, `--profile`, or `--auth`.

Assume the active MCP server session already uses the intended OCI profile for the conversation. Do not explain server startup, session authentication, or profile selection unless the user asks about the MCP server itself.

## Workflow Highlights

- Establish ExaDB-XS from explicit service context or verified resource ancestry. An Exascale DB Storage Vault request supplies Exascale context, but a vault list/get alone does not prove XS association. For a generic OCI database, DB home, CDB, PDB, or VM cluster request without explicit service context or verified ancestry, ask which database service the user means.
- For list/read, resolve direct OCID or compartment and region first.
- Ask for a region only for regional workflows; never silently use a profile region.
- If the user selects `all regions`, list subscribed regions and consolidate the regional results.
- Resolve the storage vault and VM cluster in their respective compartments; those compartments may differ. Verify their association using the cluster's returned `exascale-db-storage-vault-id` and the vault's OCID. Use the cluster's own compartment for DB home and database reads; a vault not found in that compartment is not evidence that it is unlinked.
- Database inventory may start from a known ExaDB-XS VM cluster; vault detail is optional unless requested. List PDBs only when requested.
- Do not collect inputs for or execute resource mutations.

## Server Surfaces

| Surface | Type | Use it for | Key rule |
| --- | --- | --- | --- |
| `run_oci_command` | Tool | Execute OCI commands | Pass text after `oci` only |
| `get_oci_command_help` | Tool | Inspect command syntax | Do not include `--help` |
| `resource://oci-api-commands` | Resource | Discover command families | Read it as a resource |

## Read-only Boundary

This skill currently supports read-only operations only: `list`, `show`, `get`, `inspect`, and `inventory`.

Explicitly deny `create`, `provision`, `build`, `add`, `update`, `patch`, `scale`, `move`, `change-compartment`, `delete`, `remove`, `upgrade`, `clone`, `start`, and `stop` requests. State that ExaDB-XS mutation operations are currently disabled and that this skill supports read-only OCI API MCP operations only.

For a denied mutation, do not collect mutation inputs, call `get_oci_command_help`, or call `run_oci_command` for that operation.

## Absolute Rules

1. Execute every OCI operation through `oci-api-mcp-server` only.
2. Never include `oci`, `--profile`, or `--auth` in a command string.
3. Resolve names to OCIDs before read operations.
4. Resolve regional scope before any regional ExaDB-XS command.
5. Resolve inventory top-down; verify direct DB-home, database/CDB, and PDB gets bottom-up to an ExaDB VM cluster as described in `references/validation.md`.
6. Do not use `oci search` for resource resolution.
7. When a VM cluster OCID is known, run `db exadb-vm-cluster get --exadb-vm-cluster-id <OCID>`, extract `output.data["compartment-id"]`, and reuse it for DB home and database work.
8. Never scope `db db-home list`, `db database list`, `db pluggable-database list`, or `db backup list` with `--compartment-id` alone.
9. Always include `--vm-cluster-id` for `db db-home list` and `db database list`.
10. Scope `db pluggable-database list` and `db backup list` with `--database-id`.
11. Use `--compartment-id-in-subtree true` only with `iam compartment list`, never a `db` command.
12. If the local MCP command denylist rejects a read before execution, report the local denial and stop; never fall back to direct shell execution. This denylist does not grant OCI IAM permissions.
13. Call `get_oci_command_help` before constructing a read command whose flags are uncertain.

## MCP Server Contract

Profile and auth are server-level settings, not tool-call options. Never add `--profile` or `--auth` to a command string, and do not run `oci session authenticate` through this path.

Pass commands exactly as the OCI CLI command text following `oci`. Examples:

```json
{"tool":"run_oci_command","arguments":{"command":"db exadb-vm-cluster list --compartment-id <COMPARTMENT_OCID> --region <REGION> --all"}}
```

```json
{"tool":"run_oci_command","arguments":{"command":"db exadb-vm-cluster get --exadb-vm-cluster-id <VM_CLUSTER_OCID> --region <REGION>"}}
```

## Compartment Operations

Compartment discovery is tenancy-global. This skill can list or resolve existing compartments, but does not create compartments. Obtain the tenancy OCID from the user or verified server context; if neither is available, ask. `iam region-subscription list` provides subscribed regions only, not the tenancy OCID. Then list descendants with:

```json
{"tool":"run_oci_command","arguments":{"command":"iam compartment list --compartment-id <TENANCY_OCID> --compartment-id-in-subtree true --all"}}
```

For a compartment name, match `output.data[].name`: use the one matching OCID; if multiple match, show the OCIDs and ask the user; if none match, confirm tenancy root or offer the full list.

## Resolution Order

1. For inventory or name resolution, resolve compartment or tenancy root, then the user-supplied region for regional work.
2. For database inventory, start from a known ExaDB-XS VM cluster; vault detail is optional unless requested. For vault inventory, resolve candidate vaults and verify returned cluster associations. For a direct resource OCID, resolve its region if regional, run the matching `get`, and verify direct DB-home, CDB, or PDB ancestry as described in `references/validation.md`.
3. Get live command help before fragile read syntax.
4. Execute through `run_oci_command`.
5. Stop after requested reads, required ancestry checks, and supported pages are complete. Do not poll unless requested.

## Service Context

An Exascale DB Storage Vault list provides a VM-cluster count, not `vm-cluster-ids`. Get each relevant candidate vault to obtain the `vm-cluster-ids` array, then verify associated clusters using the canonical rule in [references/validation.md](validation.md). A populated `exadata-infrastructure-id` excludes XS; a null or absent value does not establish XS. An explicit XS request does not classify every vault in the compartment as XS. Generic OCI database, DB home, CDB, PDB, or VM cluster names are not enough; if ancestry cannot be verified, ask which service the user means.

## IAM Prerequisites

The OCI principal configured for this MCP session must already have applicable permissions in the relevant compartments. Vault and cluster list/get reads require permissions for the `exascale-db-storage-vaults` and `exadb-vm-clusters` resource types, respectively. The MCP command denylist only blocks local command execution; it does not grant IAM permissions. Do not create or suggest automatic policy grants as part of a read.

## Resource Hierarchy And Existing-Resource Resolution

```text
compartment A -> Exascale DB Storage Vault
                         -- associated with --> ExaDB VM cluster <- compartment B
                                                   -> DB home
                                                     -> database / CDB
                                                       -> pluggable database / PDB
```

Compartments A and B may differ; the vault-to-cluster association does not imply compartment containment. Database inventory may start from a known ExaDB-XS VM cluster; vault detail is optional unless requested. For vault inventory, resolve candidate vaults and their associated clusters in their respective compartments, then verify the relationship using the cluster's returned `exascale-db-storage-vault-id` and the vault's OCID. Do not infer that a linked vault is absent because it is not in the cluster's compartment. Use the VM cluster's own compartment for DB home and database reads, not the vault's compartment. A direct DB-home, database/CDB, or PDB get may start bottom-up; verify its ancestry to an ExaDB VM cluster through the read-only gets in `references/validation.md` before treating it as ExaDB-XS. Do not gather child inputs before the parent is resolved, and do not collect inputs for new resources.

- The Exascale DB Storage Vault is the shared storage pool associated with its VM cluster.
- The ExaDB VM cluster is the compute layer linked to its vault.
- A DB home is the Oracle software home on the VM cluster.
- A database/CDB is under a DB home; a PDB is under one database/CDB.

## Scoping Rules

- Never run `db database list` with only `--compartment-id`; always anchor it to a specific ExaDB-XS VM cluster with `--vm-cluster-id`, then group by `db-home-id` or filter for one DB home.
- Never run `db db-home list` with only `--compartment-id`; always include `--vm-cluster-id`.
- Never run `db pluggable-database list` or `db backup list` with only `--compartment-id`; always include `--database-id`.

## Region Handling

Ask for one region or `all regions` for every regional ExaDB-XS workflow. For `all regions`, first run `iam region-subscription list`, filter subscribed regions, then run the requested operation in each region. Do not ask for a region for tenancy-global IAM compartment discovery.

Storage vaults and ExaDB-XS clusters are availability-domain-local. Keep the region scope required by the command, and use returned `availability-domain` metadata to identify the resource's AD. Do not require an AD parameter for list/get; apply an optional requested-AD filter only when current command help supports it, otherwise filter returned records. When an AD is already known from a get, retain it as part of the resource scope.

## Resource Resolution Patterns

### Exascale DB Storage Vault

Use `db exascale-db-storage-vault list --compartment-id <COMPARTMENT_OCID> --region <REGION> --all` to list and `get --exascale-db-storage-vault-id <OCID>` to inspect.

### ExaDB VM Cluster

Use `db exadb-vm-cluster list --compartment-id <COMPARTMENT_OCID> --region <REGION> --all` to list and `get --exadb-vm-cluster-id <OCID>` to inspect. Resolve the parent storage vault for resource context when needed.

### DB Home

List DB homes against the resolved VM cluster using `db db-home list --compartment-id <COMPARTMENT_OCID> --vm-cluster-id <VM_CLUSTER_OCID> --region <REGION>`. For a direct DB-home get, verify its parent VM cluster as described in `references/validation.md`.

### Database

List databases under the resolved ExaDB VM cluster with `db database list --compartment-id <COMPARTMENT_OCID> --vm-cluster-id <VM_CLUSTER_OCID> --region <REGION>`. For a direct database/CDB get, verify the parent chain as described in `references/validation.md`.

### Pluggable Database

List PDBs only under a resolved database using `db pluggable-database list --database-id <DATABASE_OCID> --region <REGION>`. For a direct PDB get, verify the parent chain as described in `references/validation.md`.

## List And Read Operations Usually Need Scope

For inventory: resolve compartment and region, list ExaDB VM clusters, then drill into databases. Add storage-vault and DB-home detail when requested. Do not treat a bare compartment-level database list as sufficient ExaDB-XS scoping.

Never run `db database list` or `db db-home list` with only `--compartment-id`; always add `--vm-cluster-id`. Never run `db pluggable-database list` or `db backup list` with only `--compartment-id`; always add `--database-id`.

### List ExaDB VM Clusters

Resolve compartment and region first; accept one region or `all regions`.

```json
{"tool":"run_oci_command","arguments":{"command":"db exadb-vm-cluster list --compartment-id <COMPARTMENT_OCID> --region <REGION> --all"}}
```

For `all regions`, list subscribed regions first, then run the list once per region.

### List Databases

Resolve a VM cluster by OCID, name, or compartment-and-region list. List databases only with `--vm-cluster-id`, then group by `db-home-id` or filter client-side for one DB home:

```json
{"tool":"run_oci_command","arguments":{"command":"db database list --compartment-id <COMPARTMENT_OCID> --vm-cluster-id <VM_CLUSTER_OCID> --region <REGION>"}}
```

For one DB home only, filter `data[?"db-home-id"=='<DB_HOME_OCID>']`. The CLI wrapper paginates DB homes internally, then calls the database API with `dbHomeId` once per DB home. It exposes no `--all`, `--page`, or `--db-home-id` option for `db database list`; each per-home response is one API page, so report completeness as unverified when further pages cannot be retrieved. Never return a flat compartment-wide database list without VM-cluster and DB-home context.

### List Pluggable Databases

Resolve the parent database/CDB, then list only with `--database-id`:

```json
{"tool":"run_oci_command","arguments":{"command":"db pluggable-database list --database-id <DATABASE_OCID> --region <REGION>"}}
```

## Error Handling

- A local MCP command-denylist rejection occurs before OCI execution and may return only an error. A command that ran and returned a nonzero result includes command/output/error/returncode; diagnose OCI service errors from that result, not as a local denylist rejection.
- **Unexpected argument or missing parameter:** call `get_oci_command_help` for the exact command group, rebuild the command, and retry once.
- **Unauthorized, invalid token, or expired session:** report that the MCP server session is not authenticated for its selected profile or tenancy; do not add `--auth` or `--profile` as a workaround.
- **Forbidden:** report the failed operation and its scope as an IAM-policy issue.
- **Not found:** re-resolve the resource and parent chain before retrying.
- **Region/service unavailable:** report the failing region and continue remaining requested regions for `all regions` unless the user asked to stop.
- **Local MCP command denylist rejects a command:** report the local denial and stop; do not fall back to direct shell execution. For an executed command's nonzero result, diagnose the returned OCI error instead.

## Common Pitfalls

- Confusing ExaDB-XS with ExaCS/ExaDB-D or ExaCC: `exadb-vm-cluster` is ExaDB-XS; `cloud-vm-cluster` is ExaDB-D; `vm-cluster` is ExaCC.
- Listing databases or DB homes with only `--compartment-id`.
- Silently defaulting the region.
- Polling by default.
- Passing `oci`, `--profile`, `--auth`, or `--help` in MCP tool input.

## Correct And Incorrect Command Examples

Correct:

```json
{"tool":"run_oci_command","arguments":{"command":"db exadb-vm-cluster list --compartment-id <COMPARTMENT_OCID> --region <REGION>"}}
```

```json
{"tool":"run_oci_command","arguments":{"command":"db database list --compartment-id <COMPARTMENT_OCID> --vm-cluster-id <VM_CLUSTER_OCID> --region <REGION>"}}
```

Incorrect:

```json
{"tool":"run_oci_command","arguments":{"command":"oci db exadb-vm-cluster list --profile DEFAULT --compartment-id <COMPARTMENT_OCID>"}}
```

The latter incorrectly includes the executable and per-call profile.

```json
{"tool":"run_oci_command","arguments":{"command":"db database list --compartment-id <COMPARTMENT_OCID> --region <REGION>"}}
```

This database list is missing the required VM-cluster scope anchor.

## Sources

- [ExaDB-XS IAM policy details](https://docs.oracle.com/en-us/iaas/exadb-xs/doc/exadb-xs-policy-details.html)
- [OCI CLI `db database list`](https://docs.oracle.com/en-us/iaas/tools/oci-cli/latest/oci_cli_docs/cmdref/db/database/list.html)
- [Python SDK ExascaleDbStorageVault](https://docs.oracle.com/en-us/iaas/tools/python/latest/api/database/models/oci.database.models.ExascaleDbStorageVault.html)
- [Python SDK ExascaleDbStorageVaultSummary](https://docs.oracle.com/en-us/iaas/tools/python/latest/api/database/models/oci.database.models.ExascaleDbStorageVaultSummary.html)
- [Python SDK ExadbVmCluster](https://docs.oracle.com/en-us/iaas/tools/python/latest/api/database/models/oci.database.models.ExadbVmCluster.html)

- [OCI CLI database wrapper implementation](https://github.com/oracle/oci-cli/blob/master/services/database/src/oci_cli_database/database_cli_extended.py)
