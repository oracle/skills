# ExaDB-XS Read Validation Reference

## Purpose

Use this reference only after the request has passed the read-only operation gate in `SKILL.md`. It validates the scope of permitted `list` and `get` requests; it must not be used to prepare, validate, or execute a mutation.

## Rules

- First confirm the requested command is an allowed ExaDB-XS `list` or `get` command. If it is a create, update, delete, patch, move, or another denylisted operation, stop and state that ExaDB-XS mutation operations are currently disabled and this skill supports read-only OCI API MCP operations only.
- Use `get_oci_command_help` for the exact permitted command. Current help is authoritative for required flags, pagination, and filters.
- Require the scope indicated by current help. Do not invent OCIDs, display names, regions, or parent relationships.
- For a direct ExaDB-XS resource OCID, use the matching permitted `get` command to confirm its resource type when needed. For a direct DB-home, database/CDB, or PDB get, verify the parent chain before treating it as ExaDB-XS.
- For direct gets, verify shared-resource ancestry bottom-up: PDB `container-database-id` → database get and `db-home-id` → DB home get and `vm-cluster-id` → `db exadb-vm-cluster get`. Use the returned OCID at each step. A generic direct get without a complete chain remains unverified.
- For name resolution, use only a permitted ExaDB-XS `list` command in a known scope. Present all matches and require the user to choose; never select a resource automatically.
- Database inventory may start from a known ExaDB-XS VM cluster; vault detail is optional unless requested. For vault inventory, resolve candidate vaults and associated clusters in their respective compartments; no same-compartment requirement applies. Verify association using the cluster's returned `exascale-db-storage-vault-id` and the vault OCID. Use the VM cluster's own compartment for DB home and database reads, then resolve the database/CDB before PDBs. Direct child gets may begin bottom-up as described above.
- A populated `exadata-infrastructure-id` excludes the vault from ExaDB-XS. A null or absent value does not establish XS association. The vault list summary has a VM-cluster count but no `vm-cluster-ids`; get each relevant candidate vault to obtain the `vm-cluster-ids` array. For every returned ID, run `db exadb-vm-cluster get --exadb-vm-cluster-id <VM_CLUSTER_OCID> --region <REGION>` and compare its `exascale-db-storage-vault-id` with the vault OCID. A matching relationship verifies XS association when `exadata-infrastructure-id` is not populated. Empty IDs and missing, failed, or unverifiable links remain unresolved; do not claim non-XS from missing evidence. An explicit XS request does not classify every vault in a compartment as XS.
- Vaults and ExaDB-XS clusters are availability-domain-local. Retain returned `availability-domain` metadata; do not require an AD flag for list/get. Filter returned records by requested AD unless current command help supports a server-side AD filter.
- The configured OCI principal must already have applicable permissions in each relevant compartment. The MCP command denylist does not grant IAM permissions; vault and cluster reads use `exascale-db-storage-vaults` and `exadb-vm-clusters` resource types, respectively.
- If a required parent ID is missing or a parent get fails or is denied, report that service ancestry is unverified; do not infer a service mismatch. For command errors, follow [Error Handling](oci-api-mcp-server.md#error-handling): for unexpected arguments or missing parameters, check exact-command help, correct the syntax, and retry once; for unavailable regions in an `all regions` request, report the failure and continue the other regions unless asked to stop.

## Pagination

For any list, use `--all` only when exact-command help supports it. Otherwise, follow returned next-page tokens when current help supports the matching page argument, stopping when no next-page token remains. If the command cannot expose or retrieve further pages, report inventory completeness as unverified. The OCI CLI `db database list` wrapper paginates DB homes and calls the database API once per DB home; the CLI exposes no `--all`, `--page`, or `--db-home-id` option for that command. Each per-home API response is one page, so completeness is unverified when additional-page retrieval is unavailable. Continue until requested reads, supported pages, and ancestry checks are complete; do not stop at the initial response or poll for completion unless requested.
