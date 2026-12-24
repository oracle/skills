# Upstream Exadata Database module

Source repository: `https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database`

Canonical upstream folder: `https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database/tree/main/exadata-database`

Exact supported submodule: `exadata-database`. This skill is limited to Exadata Database Service on Dedicated Infrastructure (ExaDB-D).

Upstream revision checked while aligning this skill: `15981ceba85ece128702172445015b344d116e36`. Re-check `README.md`, `SPEC.md`, `variables.tf`, and the relevant wrapper/child implementation at the user's approved pin before generating configuration. The README may document behaviors or dependency resolution that require implementation inspection; do not infer those from the object type alone.

## Supported resource families

| Capability | Module input | Dependency order |
| --- | --- | --- |
| Cloud Exadata Infrastructure | `cloud_exadata_infrastructures_configuration` | 1 |
| Cloud VM Cluster | `cloud_vm_clusters_configuration` | 2 |
| DB Home | `cloud_db_homes_configuration` | 3 |
| Container Database | `databases_configuration` | 4 |
| Pluggable Database | `pluggable_databases_configuration` | 5 |

The skill may use `compartments_dependency`, `subscription_dependency`, `network_dependency`, `exadata_database_dependency`, `secrets_dependency`, `default_compartment_id`, default tags, `module_name`, and `enable_output` as documented by the approved upstream revision. It must not generate prerequisite IAM or network resources.

## Unsupported request handling

Reject a requested feature that cannot be expressed by these documented inputs or requires a separate upstream module. Use this exact pattern:

> The Terraform module for `<capability>` is not supported by `oci-landing-zones/terraform-oci-modules-oracle-database/tree/main/exadata-database`, so I cannot generate a module block for it.

If a request mixes supported and unsupported work, ask whether to continue with the supported portion only.

## Dependency model

OCID-valued inputs can be literal OCIDs or supported producer-map keys. For `cloud_vm_clusters_configuration[*].exadata_infrastructure_id`, the module resolves either a key in the same module's `cloud_exadata_infrastructures_configuration.cloud_exadata_infrastructures` map or a key in `exadata_database_dependency.cloud_exadata_infrastructures` to an infrastructure ID. The field is optional in the static object type, but the implementation uses it to populate the Cloud VM Cluster's parent infrastructure ID, so it is required in practice for every cluster. Preserve the key and its source; do not replace it with a guessed or copied OCID.

`exadata_database_dependency` supports prior-stack or same-apply producer maps for Exadata infrastructures, Cloud VM Clusters, DB Homes, CDBs, and PDBs. The input map entries contain `id`; infrastructure, VM Cluster, and DB Home entries may also contain `compartment_id`. Preserve a producer output expression in HCL when the producer is in the same apply. For an already-created external resource, validate the resolved `id` through OCI MCP. The dependency keys support the Exadata Infrastructure → VM Cluster → DB Home → CDB → PDB chain, including PDB clone source references where the approved upstream contract accepts them.

When the same key exists in both a local producer map and the corresponding `exadata_database_dependency` map, the upstream implementation resolves the local resource first. Do not generate a configuration that relies on a duplicate key to select the external resource; use a distinct, unambiguous key or ask the user which resource they intend.

For VM Cluster network inputs, use supplied literal OCIDs as given and OCI-validate them. A same-apply network producer is another supported source, but its presence alone does not select it. A supplied key selects that producer only when it matches that producer's documented output key and no other configured source can resolve it; if the key is ambiguous, ask which source the user intends. When no OCID or unambiguous producer key is supplied, ask the user before using the producer's documented output. Once selected, pass its output to `network_dependency` as a Terraform expression and check the producer configuration locally; do not require its IDs to be known before apply. Never replace a user-supplied OCID with a producer key or output. A DB Home can refer to a local or `exadata_database_dependency.cloud_vm_clusters` key, a CDB to a local or `exadata_database_dependency.database_homes` key, and a PDB to a local or `exadata_database_dependency.databases` key. Preserve supported keys exactly and do not replace a declared key with a guessed OCID.
