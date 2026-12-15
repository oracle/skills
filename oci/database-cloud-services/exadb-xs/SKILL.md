---
name: exadb-xs
description: Perform read-only Oracle ExaDB-XS (Exadata Database Service on Exascale Infrastructure) operations exclusively through the oracle/mcp oci-api-mcp-server. Use for ExaDB-XS requests and service-context verification involving Exascale DB Storage Vaults, ExaDB VM clusters, DB homes, databases/CDBs, or PDBs.
---

# ExaDB-XS

## Overview

`ExaDB-XS` means Exadata Database Service on Exascale Infrastructure throughout this skill.
This skill has one execution path: operate ExaDB-XS directly through `oracle/mcp oci-api-mcp-server`.

For every ExaDB-XS request, use the OCI API MCP server. Terraform and HCL requests are outside this skill; do not generate Terraform files or invoke Terraform.

## Service Defaults

Use this skill when the request explicitly names ExaDB-XS or asks to verify a shared resource's service. An explicit request activates the skill but does not prove a resource belongs to ExaDB-XS. Classify vaults using [references/validation.md](references/validation.md); an Exascale DB Storage Vault request alone does not establish XS association. An explicit request to inspect XS does not make every vault in a compartment an XS vault. Generic OCI database, DB home, CDB, PDB, or VM cluster requests need verified ancestry; if it is unavailable, ask which database service the user means.

## Resource Hierarchy

Follow this hierarchy strictly:

```text
compartment A -> Exascale DB Storage Vault
                         -- associated with --> ExaDB VM cluster <- compartment B
                                                   -> DB home
                                                     -> database / CDB
                                                       -> pluggable database / PDB
```

Compartments A and B may differ. The vault-to-cluster association does not imply compartment containment. Database inventory may start from a known ExaDB-XS VM cluster; vault detail is optional unless requested. For vault inventory, resolve candidate vaults and associated clusters in their respective compartments, then verify the relationship using the cluster's returned `exascale-db-storage-vault-id` and the vault's OCID. Do not infer that a linked vault is absent because it is not in the cluster's compartment. Use the VM cluster's own compartment for DB home and database reads, not the vault's compartment. A direct DB home, CDB, or PDB get may start bottom-up; verify its ancestry to an ExaDB VM cluster as described in `references/validation.md` before treating it as ExaDB-XS. Do not collect inputs for creating or changing resources.

## Routing Workflow

1. Identify the resource family and action.
2. Apply the MCP-only and mutation-denial rules.
3. Read `references/oci-api-mcp-server.md`.
4. Read `references/validation.md` and establish service context and required read scope.
5. Collect required parameters using those rules and current command help.
6. Execute the read-only operation through the OCI API MCP server.

### Step 1: Identify the action

Common action families:

- list, show, get, inspect, inventory

### Denied mutation actions

This skill is read-only. Explicitly deny requests for `create`, `provision`, `build`, `add`, `update`, `patch`, `scale`, `move`, `change-compartment`, `delete`, `remove`, `upgrade`, `clone`, `start`, or `stop` operations.

For a denied request, respond that ExaDB-XS mutation operations are currently disabled and that this skill supports read-only OCI API MCP operations only. Do not read mutation instructions, collect mutation inputs, call `get_oci_command_help`, or call `run_oci_command` for the denied operation.

### Step 2: Use OCI API MCP execution

- Execute every ExaDB-XS operation through `oracle/mcp oci-api-mcp-server` only.
- Do not run `oci ...` commands in a shell for this skill.
- Apply the denied-mutation rule before reading the reference or collecting inputs.
- If the user asks for Terraform or HCL, state that this skill supports only direct OCI API MCP operations; do not generate files or invoke Terraform.

### Step 3: Read the correct reference

- Read [references/oci-api-mcp-server.md](references/oci-api-mcp-server.md) for direct OCI operations through MCP.

### Step 4: Read the validation reference

Read [references/validation.md](references/validation.md) before classifying resources or establishing read scope.

### Step 5: Collect parameters in the correct order

Apply these collection rules:

- Never invent OCIDs, region names, availability domains, Grid image IDs, DB versions, shapes, subnet IDs, NSG IDs, passwords, or display names.
- Resolve existing resources by specific OCID, exact display name, or an inventory list.
- For vault list/get requests, apply the vault service-context checks above; do not classify every compartment vault as ExaDB-XS based on the request alone.
- For inventory, resolve the existing parent before asking child-layer questions. For a direct child get, verify its service through the parent chain in `references/validation.md`.
- Never echo admin passwords, SSH private keys, API private keys, wallet secrets, or session tokens back to the user.

### Step 6: Execute read-only operations

- Execute only after the read-only scope is resolved.
- Do not request mutation confirmation because mutation operations are denied.
- Complete requested reads, required ancestry checks, and supported pages; do not poll for asynchronous completion unless the user explicitly asks.

## Reference Map

### `references/oci-api-mcp-server.md`

Read for direct MCP operations, compartment resolution, ExaDB-XS inventory, command help, and error handling. It is the source of truth for read-only MCP execution.

### `references/validation.md`

[Validation](references/validation.md) — scope and identity validation for permitted ExaDB-XS reads.

## Required Behaviors

### When the user asks for a mutation

Explicitly deny the request because ExaDB-XS mutation operations are currently disabled. Do not collect inputs or call an MCP tool for the denied operation.

### When the user says "make Terraform code"

State that this skill supports only direct OCI API MCP operations. Do not generate Terraform files, invoke Terraform, or read a Terraform reference.

### When the user says "run the OCI CLI command using MCP server"

If the command is read-only, read [references/oci-api-mcp-server.md](references/oci-api-mcp-server.md) and [references/validation.md](references/validation.md), collect runtime scope using those rules, and execute only through MCP. Otherwise deny it before any MCP call.
