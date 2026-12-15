# ExaDB-D Scope and Ancestry Validation

## Purpose

Apply this reference to reads and mutations in the Cloud Exadata Infrastructure / Cloud VM Cluster hierarchy supported by this skill. Exascale DB Storage Vault is a separate resource family in the ExaDB-D scope; do not infer a parent or child relationship between a vault and the hierarchy below unless returned resource data establishes it. Check the exact MCP command path for every operation, including reads; a mutation also requires verified target scope before execution. A permitted command and a verified target are separate requirements. Secret-bearing inputs also require [secret-handling.md](secret-handling.md); ancestry verification does not establish secret safety.

## Rules

- Perform validation through the OCI API MCP server using permitted `list` and `get` calls. Use `get_oci_command_help` for each exact read subcommand; current help is authoritative for required flags, pagination, and filters.
- Require an explicit region for regional calls and use it consistently for the target and its parent lookups. Never silently use the profile region.
- Require the scope indicated by current help. Do not invent OCIDs, display names, regions, or parent relationships.
- A supplied database, DB Home, PDB, or backup OCID may be read with its matching shared `get` command to discover its parents before service membership is known. Successful shared-resource reads, OCID prefixes, names, and the user's generic service wording do not by themselves prove ExaDB-D membership.
- For an individual name, use allowed discovery reads within the requested scope and verify candidate ancestry. Use a unique verified match only after resolution is complete; present multiple matches and ask the user to choose. An inventory request covers all matching resources in scope without individual selection.
- Skip resource-existence and access validation for non-ExaDB-D inputs. Do not run non-ExaDB-D commands to resolve or validate compartments, VCNs, subnets, NSGs, identity, or regions, or require another skill to validate them. Use known identifiers and ask only for missing OCIDs or explicit region details.
- If an allowed read command fails, report the sanitized error and follow [error handling](oci-api-mcp-server.md#error-handling). Ask for corrected scope or an OCID only when evidence identifies an input problem; an access failure alone does not establish that the identifier is wrong. Do not execute a dependent mutation while ancestry is unverified, or retry by switching to a mutation or a direct OCI CLI command.

## Database inventory and name resolution

Choose the procedure from the user's requested scope. Reuse supplied or already resolved identifiers; ask for missing information only. Use current command help and the explicit region for every applicable MCP read. Use compartment OCIDs to scope database calls without validating the compartments as IAM resources; ExaDB-D resource ancestry still requires verification.

### Compartment database inventory

1. Obtain the compartment OCID from the request or current context. If it is missing, including when only an unresolved compartment name is supplied, ask for the OCID. Do not perform IAM compartment discovery or validation.
2. List databases with `db database list --compartment-id <compartment_id> --region <region>` and complete pagination. The compartment-wide list is allowed for discovery even though it may contain other services. Do not first require the user to select a cluster, and do not add a cluster filter to this request. Include child compartments only if the user requested them and their OCIDs are available. Report database-list failures through the existing error-handling rules without adding compartment validation calls.
3. For every distinct returned database OCID, call `db database get` and trace its parents using the ancestry rules below, including DB Home lookup when needed and verification of the resulting Cloud VM Cluster. Reuse verified parent reads across databases, but do not replace the individual database gets with assumptions from the compartment list.
4. Consolidate only databases verified as ExaDB-D in the requested compartment and region, deduplicated by OCID. Check returned compartment identifiers against the requested scope; resolve discrepancies before including a resource. Follow the result-handling rules below for excluded or unverifiable candidates.

### Cluster database inventory

1. Resolve the requested cluster OCID. If only a name is given, obtain the compartment OCID as above, then use `db cloud-vm-cluster list` in that compartment and region. Ask for missing lookup scope; use a unique match and ask for cluster selection only when multiple matches remain. A supplied cluster OCID can proceed directly to the cluster get below without a user-supplied compartment.
2. Call `db cloud-vm-cluster get`, confirm the returned ID, and obtain its `compartment-id`. Use that returned compartment without asking the user to supply it again. If the user also specified a different compartment, resolve the discrepancy before listing databases.
3. List databases with `db database list --compartment-id <returned_compartment_id> --vm-cluster-id <verified_cluster_id> --region <region>` and complete pagination. The verified cluster and correctly filtered list establish ancestry for these results; individual database gets are needed only for additional requested details or conflicting relationships.
4. Return all databases matching that cluster scope without individual selection. For an explicit request covering multiple clusters, apply this procedure to every cluster in the requested scope and consolidate the results.

### Individual names and inventory results

- For an individual request such as `Show database SALES`, use the appropriate compartment or cluster procedure to resolve matching candidates. A supported name filter may narrow discovery, but service ancestry must still be verified. After complete resolution, use one verified match, ask the user to select among multiple verified matches using database OCIDs and cluster details, or report no verified match. If failed lookups leave possible matches unresolved, disclose that uncertainty and obtain a specific OCID or narrower scope when needed; do not silently choose one.
- For an inventory request, process all candidates in scope. Exclude resources established as outside the supported hierarchy; record unverifiable candidates separately and continue with the rest. Include only verified ExaDB-D resources in the consolidated database list, and report any skipped candidates or lookup failures with sanitized reasons. A failure for one candidate does not stop the entire inventory.
- Report the compartment/cluster and region covered. If pagination, discovery, or ancestry checks are incomplete, mark the result as partial and explain the missing coverage. An empty verified list with unresolved candidates does not establish that no ExaDB-D databases exist. Do not claim complete inventory beyond the visibility provided by OCI.

## Exascale DB Storage Vault inventory and name resolution

Check `get_oci_command_help` for the exact vault `list` or `get` path before execution. Require an explicit region for regional calls.

- For a supplied vault OCID, use `db exascale-db-storage-vault get` and confirm the returned resource ID matches the requested ID. Do not infer a parent or child relationship to the Cloud Exadata Infrastructure / Cloud VM Cluster hierarchy unless returned resource data establishes it.
- For a compartment inventory or a name lookup, obtain the compartment OCID and use `db exascale-db-storage-vault list` in the requested region. Use a name or infrastructure filter only if exact current help supports it. If the user specifies a Cloud Exadata Infrastructure and current help exposes `--exa-infra-id`, it may be used to filter vaults linked to that infrastructure.
- Complete pagination using the exact list help and returned next-page token. Apply [Pagination](#pagination): use `--all` only when exact help lists it; otherwise use the documented page argument. If discovery or pagination is incomplete, report the result as partial. Resolve an individual name only after complete lookup; use a unique verified match, or show multiple matches and ask the user to choose.
- A vault-specific `list` or `get` identifies the resource as an Exascale DB Storage Vault. Do not claim an additional relationship to a Cloud Exadata Infrastructure or VM Cluster unless the returned data establishes it.

## Resolve shared-resource ancestry

Use parent identifiers returned by OCI, not a guessed relationship or an unrelated cluster supplied alongside the target. At each lookup, confirm that the returned resource ID matches the requested ID. CLI response fields use hyphens; SDK model properties use underscores.

| Starting resource | Parent resolution |
| --- | --- |
| Database/CDB | Use the returned `vm-cluster-id`. If absent, fetch the returned `db-home-id` with `db db-home get` and use that home's `vm-cluster-id`. |
| DB Home | Use the returned `vm-cluster-id`. |
| PDB | Fetch the returned `container-database-id` with `db database get`, then follow the database/CDB resolution above. |
| Backup | Read the supplied backup with `db backup get`, fetch its returned source `database-id` with `db database get`, then follow the database/CDB resolution above. |

Verify the resulting cluster identifier with `db cloud-vm-cluster get --cloud-vm-cluster-id <returned_vm_cluster_id> --region <region>`, or a matching Cloud VM Cluster entry already returned by a permitted list in the current task. The returned cluster ID must match the parent ID in the traced chain. This establishes membership in the supported ExaDB-D hierarchy. A nonempty `vm-cluster-id` alone is insufficient: other database services also have VM clusters.

For direct Cloud VM Cluster or Cloud Exadata Infrastructure targets, a matching response from the corresponding service-specific `get` or `list` establishes the resource type. A Cloud VM Cluster response also supplies its `cloud-exadata-infrastructure-id`; there is no need to fetch the infrastructure solely to repeat an already established service check.

Do not request parent OCIDs from the user when the API responses already provide them. Reuse verified relationships from the current task when the target IDs and parent relationships remain the same. If API responses disagree about the same resource's parent, or a supplied current parent conflicts with the returned ancestry, resolve the mismatch before continuing. A different destination parent is expected for operations such as relocation; verify that destination independently.

## Apply the check to reads and mutations

- **Direct reads:** Complete ancestry verification before labeling a shared resource as ExaDB-D. If verification is incomplete, qualify any reported details as having unverified service membership.
- **Scoped inventory:** A verified Cloud VM Cluster and a database/DB Home list filtered to that cluster can establish ancestry for the returned resources. A compartment-wide database list requires individual database gets and ancestry verification as described above. A PDB or backup list filtered to a verified database/CDB extends that proof. Retain these relationships and investigate conflicting returned parent IDs; do not repeat a parent lookup for every child when a verified parent-filtered response already establishes it.
- **Existing-resource mutations:** Verify the exact target before calling the mutating command, even when the user supplied its OCID directly and command help succeeded.
- **Creation:** Verify the existing destination parent: the CDB for a new PDB, the DB Home or Cloud VM Cluster for a new database, the Cloud VM Cluster for a new DB Home, or the Cloud Exadata Infrastructure for a new Cloud VM Cluster. A new Cloud Exadata Infrastructure has no existing service parent to trace; that ancestry check is not applicable.
- **Operations with source and destination resources:** For cloning, relocation, or similar operations, verify the relevant existing source and destination ancestry before execution. For `db database create-from-backup`, trace the backup's source database using the table above and independently verify the destination parent. Verifying the source alone does not establish the destination's service.

## Unresolved or unsupported ancestry

- If required parent fields are missing, a parent lookup fails, or access is insufficient, report that ExaDB-D ancestry could not be verified. Do not interpret a failed Cloud VM Cluster lookup as proof of BaseDB or ExaCC, and do not execute the mutation.
- A populated `db-system-id` alone does not prove BaseDB: the DB System model also covers Exadata shapes. If only DB-system-based ancestry is available, explain that this skill supports the Cloud VM Cluster hierarchy and cannot verify this target through that hierarchy. Stop work on that individual target without guessing the service or adding `db system` lookups. During inventory or name resolution, record that candidate as unverifiable and continue with the others.
- If available evidence establishes another database service, report the target as outside this skill's scope and stop work on that individual target; during inventory or name resolution, exclude it and continue with the other candidates. Do not retry another service's command family or bypass the denylist. An ancestry failure is distinct from a command denylist rejection; do not use the denylist's unsupported-operation message for it.

## Pagination

When the user requests complete inventory, first get help for the exact `list` command. Add `--all` only if that help explicitly lists `--all` as a supported option; otherwise, do not include or recommend it. If help documents a page argument, follow each returned next-page token with that argument until no next-page token is returned, then consolidate the results. If the help or response does not provide enough information to continue pagination, report the inventory as partial and explain what could not be verified. Do not claim complete coverage unless pagination completed or the response confirms there is no next page.

## Sources

- [Database list compartment scope and VM cluster filter](https://docs.oracle.com/en-us/iaas/tools/oci-cli/latest/oci_cli_docs/cmdref/db/database/list.html)
- [Database parent identifiers](https://docs.oracle.com/en-us/iaas/tools/python/latest/api/database/models/oci.database.models.Database.html)
- [DB Home parent identifiers](https://docs.oracle.com/en-us/iaas/tools/python/latest/api/database/models/oci.database.models.DbHome.html)
- [PDB container database identifier](https://docs.oracle.com/en-us/iaas/tools/python/latest/api/database/models/oci.database.models.PluggableDatabase.html)
- [Backup source database identifier](https://docs.oracle.com/en-us/iaas/tools/python/latest/api/database/models/oci.database.models.Backup.html)
- [Cloud VM Cluster service and infrastructure relationship](https://docs.oracle.com/en-us/iaas/tools/python/latest/api/database/models/oci.database.models.CloudVmCluster.html)
- [DB System shapes, including Exadata](https://docs.oracle.com/en-us/iaas/tools/python/latest/api/database/models/oci.database.models.DbSystem.html)
