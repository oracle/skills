# Exadata input collection

Read the section for every requested resource family, in order. At the approved upstream pin, consult `README.md`, `SPEC.md`, and `variables.tf` for the accepted object types, then inspect the wrapper/child implementation for key resolution and pass-through behavior before generating advanced options.

All top-level module inputs are optional (`null` or a documented default). The tables below distinguish the attributes Terraform requires *when a corresponding configuration object is supplied*. “Conditional” means required by the workflow or relevant source mode, rather than by the static object type alone.

## Top-level module inputs

| Input | Required | Default | Purpose |
| --- | --- | --- | --- |
| `cloud_exadata_infrastructures_configuration` | No | `null` | Cloud Exadata Infrastructure configuration object containing the `cloud_exadata_infrastructures` map. |
| `cloud_vm_clusters_configuration` | No | `null` | Cloud VM Cluster map. |
| `cloud_db_homes_configuration` | No | `null` | DB Home map. |
| `databases_configuration` | No | `null` | Container Database map. |
| `pluggable_databases_configuration` | No | `null` | Pluggable Database map. |
| `compartments_dependency` | No | `null` | Map of externally managed compartment objects containing `id`. |
| `default_compartment_id` | Conditional | `null` | Default for Exadata Infrastructure and Cloud VM Cluster resources when their effective compartment is not supplied or inherited from the selected infrastructure. Accepts a compartment OCID, the tenancy OCID for the root compartment, or a `compartments_dependency` key. |
| `exadata_database_dependency` | Conditional | `null` | Dependency maps for existing or same-apply Exadata resources: `cloud_exadata_infrastructures`, `cloud_vm_clusters`, `database_homes`, `databases`, and `pluggable_databases`. Each entry has an `id`; infrastructure, VM Cluster, and DB Home entries may also have a resolved literal `compartment_id` OCID. |
| `network_dependency` | Conditional | `null` | Supply a key-to-ID map when using subnet or NSG keys; wire a same-apply producer's documented output here only after the user chooses it or supplies a key that uniquely resolves to it. |
| `subscription_dependency` | Conditional | `null` | Supply when using subscription keys instead of literal IDs. |
| `secrets_dependency` | Conditional | `null` | Map logical secret keys to OCI Vault secret OCIDs using `{ id = "..." }`; used by supported `*_secret_id` credential fields. |
| `default_defined_tags` / `default_freeform_tags` | No | `{}` | Default tags. |
| `module_name` | No | `"exadata-cloud-service"` | Module identifier. |
| `enable_output` | No | `true` | Enable outputs. |

## Shared prerequisites

Use the OCI provider authentication variables used by the existing project. For a new API-key-authenticated project: `tenancy_ocid`, `user_ocid`, `fingerprint`, `private_key_path`, and `region`. Never collect private-key contents.

Compartment inputs apply only to Cloud Exadata Infrastructure and Cloud VM Cluster resources. For an infrastructure, resolve `compartment_id` from its per-resource field or `default_compartment_id`. For a VM Cluster, resolve it from the cluster's `compartment_id`, the selected local or external infrastructure's `compartment_id`, or `default_compartment_id`, in that order. A supported compartment value in a resource configuration's `compartment_id` or `default_compartment_id` is a literal `ocid1.compartment...` OCID, the tenancy OCID (`ocid1.tenancy...`) for the root compartment, or a key in `compartments_dependency`. A `compartment_id` carried inside `exadata_database_dependency` must already be a resolved compartment or tenancy OCID; the Exadata module does not resolve a compartment dependency key inside that field. If a Cloud VM Cluster has a literal infrastructure OCID and no resource-level compartment, infrastructure dependency entry, or default compartment that provides the compartment, ask for an effective compartment. DB Homes, CDBs, and PDBs have no compartment input in the common database object and use their parent resource references; do not request `default_compartment_id` for a database-only request.

`exadata_database_dependency` accepts the same logical-key maps as the upstream module's Exadata resource dependency output. Each entry must contain its `id`. `cloud_exadata_infrastructures`, `cloud_vm_clusters`, and `database_homes` entries may also carry `compartment_id`, which must be a resolved compartment or tenancy OCID when supplied. For keys produced by a module in the current apply, wire the producer output as an HCL expression in `main.tf` and validate its map shape and keys locally; do not require generated OCIDs or live-read unknown IDs. For dependencies from an earlier apply, use their literal IDs and validate those IDs with OCI MCP. The selected consumer field accepts the logical key itself, not `dependency_map[key].id` written as a copied string.

If a logical key is present in both a local resource configuration map and the corresponding `exadata_database_dependency` map, the upstream implementation resolves the local resource first. Avoid duplicate keys when the user intends an external resource. Ask for a unique dependency key or a corrected configuration rather than guessing which resource is intended.

For `*_secret_id` fields, accept either a literal OCI Vault secret OCID or a key in `secrets_dependency`. A secret ID is a reference, not a password. Do not request or inspect secret contents. The applying identity must be able to read the secret bundle; upstream reads the current version and checks the resolved password's supported policy during Terraform operations. The resolved password may be stored in Terraform state, so preserve the project's encrypted and access-restricted state handling.

For each client subnet, backup subnet, and requested NSG, establish its source independently:

- A supplied literal OCID is the selected source. Preserve it exactly and validate it through OCI MCP.
- A supplied dependency key selects a same-apply producer only when it matches that producer's documented output key and no other configured source could resolve it. If the key is ambiguous, ask which source the user intends. Validate a uniquely selected key and use its associated ID according to its provenance.
- If no source is supplied and a same-apply network producer is declared, ask whether to use that producer's output or an existing-resource OCID. Do not choose the producer solely because it is present.
- After the user selects the same-apply producer, use its documented output as `network_dependency` and its declared logical keys in the VM Cluster fields, without asking for generated OCIDs. Validate the producer's structure and relationships locally as described in `validation.md`.

For an existing external network resource, its dependency object must contain the literal `id`, which must be OCI-validated. `ssh_public_keys` must be a non-empty `list(string)`. A `.tfvars` file may contain a literal public-key string, but never `file()`, `${path.module}`, or any other Terraform expression. When a user supplies a key outside the repository, copy the public key into a distinct repo-local file and resolve it with `file("${path.module}/...")` in `main.tf` through a local value or module-argument merge; make the raw variable attribute optional if it is omitted from `.tfvars`. Do not reference external absolute paths such as `Downloads`, because the Terraform execution environment may not be permitted to read them.

Ask for tags only after the required topology is known. `subscription_id` may be a literal or a `subscription_dependency` key when the documented resource supports it.

## Required object shape

Generate each configuration object in the module's dependency order and keep the nested structure intact:

- `cloud_exadata_infrastructures_configuration.cloud_exadata_infrastructures`
- `cloud_vm_clusters_configuration`
- `cloud_db_homes_configuration`
- `databases_configuration`
- `pluggable_databases_configuration`

Do not flatten a top-level object into a bare map when generating Terraform.

## Cloud Exadata Infrastructure

Collect one top-level `cloud_exadata_infrastructures_configuration` object containing a `cloud_exadata_infrastructures` map. For each map key inside `cloud_exadata_infrastructures`, require `display_name` and `shape`. Current allowed shapes: `Exadata.X11M`, `Exadata.X9M`, and `Exadata.X8M`. Collect compartment, availability domain, compute/storage counts, customer contact, server types, subscription, tags, and maintenance window only when requested.

| Required attributes | Optional attributes |
| --- | --- |
| `display_name`, `shape` | `compartment_id`, `availability_domain`, `compute_count`, `customer_contacts.email`, `database_server_type`, `storage_count`, `storage_server_type`, `subscription_id`, `defined_tags`, `freeform_tags`, `maintenance_window`, `default_maintenance_window` |

## Cloud VM Cluster

For each map key, require `backup_subnet_id`, `cpu_core_count`, `display_name`, `gi_version`, `hostname`, `ssh_public_keys`, and `subnet_id`. Also require an effective parent Exadata Infrastructure reference for every VM Cluster, even though the upstream `SPEC.md` declares `exadata_infrastructure_id` as `optional(string)`. The module implementation resolves this field to the infrastructure OCID and passes it to both its DB-server lookup and Cloud VM Cluster resource; it does not infer which infrastructure to use and cannot create a valid cluster with the field omitted.

Set `exadata_infrastructure_id` in one of these ways:

- If the infrastructure is declared in the same `cloud_exadata_infrastructures_configuration.cloud_exadata_infrastructures` map, use that exact map key. Do not ask for or invent an OCID, and do not run an OCI get for a resource that this apply will create. Validate locally that the producer key exists. If several infrastructures are declared, collect which key each VM Cluster should use.
- If the infrastructure is supplied through `exadata_database_dependency.cloud_exadata_infrastructures`, use that exact dependency key. Wire a same-apply producer's output object in `main.tf`, then validate the output shape and key locally without requesting its not-yet-created OCID. For a prior-apply dependency, validate the entry's `id` through OCI MCP.
- If the infrastructure already exists and no supported dependency map is being used, collect its literal OCID and validate it through OCI MCP.

If a key appears in both the local infrastructure map and `exadata_database_dependency.cloud_exadata_infrastructures`, the upstream implementation resolves the local resource first. Ask for a distinct key if the user intended the external infrastructure.

Collect sizing, storage/server selection, NSGs, version, license, backup, filesystem, automation, tags, and subscription inputs only when requested. OCI MCP-validate supplied IDs for existing subnets and NSGs before using them. If a same-apply network producer exists, use it only after the user confirms it as the source for each relevant input; validate its declared structure and relationships locally, pass its documented output to `network_dependency`, and defer live existence/readiness checks until Terraform plan/apply. Never replace a user-supplied OCID with a producer key or output. In all cases, validate the relationships described in `validation.md`.

| Required by the upstream object type | Optional in the upstream object type |
| --- | --- |
| `backup_subnet_id`, `cpu_core_count`, `display_name`, `gi_version`, `hostname`, `ssh_public_keys`, `subnet_id` | `exadata_infrastructure_id` (schema-optional; effective reference required for creation), `compartment_id`, `backup_network_nsg_ids`, `cloud_automation_update_details`, `cluster_name`, `data_collection_options`, `data_storage_percentage`, `data_storage_size_in_tbs`, `db_node_storage_size_in_gbs`, `db_servers`, `defined_tags`, `freeform_tags`, `domain`, `file_system_configuration_details`, `is_local_backup_enabled`, `is_sparse_diskgroup_enabled`, `license_model`, `memory_size_in_gbs`, `nsg_ids`, `ocpu_count`, `private_zone_id`, `scan_listener_port_tcp`, `scan_listener_port_tcp_ssl`, `security.zpr_attributes`, `subscription_id`, `system_version`, `time_zone`, `vm_cluster_type` |

## DB Home

For every DB-home map key, collect the VM-cluster OCID or map key and the DB-home source. The documented default source is `VM_CLUSTER_NEW`; allowed values include `NONE`, `DB_BACKUP`, and `VM_CLUSTER_NEW`. The VM Cluster reference may be a local key, an `exadata_database_dependency.cloud_vm_clusters` key, or an existing literal OCID. Validate a prior-apply dependency's `id` through OCI MCP; validate same-apply producer keys and output shape locally. Collect DB version, display name, software image, KMS settings, backup/restore details, tags, and auditing options only when needed. If the legacy nested `database` object is used, its admin credential must be supplied through exactly one of `admin_password` or `admin_password_secret_id`.

| Required attributes | Optional attributes |
| --- | --- |
| None at the DB-home object level | `database_software_image_id`, `db_system_id`, `db_version`, `defined_tags`, `display_name`, `enable_database_delete`, `freeform_tags`, `is_desupported_version`, `is_unified_auditing_enabled`, `kms_key_id`, `kms_key_version_id`, `source` (default `VM_CLUSTER_NEW`), `vm_cluster_id`, `database` |

When `database` is supplied, require exactly one of `database[*].admin_password` or `database[*].admin_password_secret_id`. For every supported password pair, do not set a nonempty literal and its matching `*_secret_id` together. Secret IDs may be Vault secret OCIDs or keys in `secrets_dependency`. Other optional fields include `backup_id`, `backup_tde_password`/`backup_tde_password_secret_id`, `character_set`, `database_id`, `database_software_image_id`, `db_backup_config`, `db_name`, `db_workload`, tags, encryption-key details, key-store/KMS values, `ncharacter_set`, `pdb_name`, `pluggable_databases`, `sid_prefix`, source encryption-key details, `tde_wallet_password`/`tde_wallet_password_secret_id`, point-in-time recovery timestamp, and `vault_id`.

## Container Database

For each database map key, require `db_home_id`, `source`, a `database` object with `db_name`, and exactly one of `database.admin_password` or `database.admin_password_secret_id`. The `db_home_id` may be a local DB Home key, an `exadata_database_dependency.database_homes` key, or an existing literal DB Home OCID. Validate a prior-apply dependency's `id` through OCI MCP; validate same-apply producer keys and output shape locally. The upstream `README.md` specifies `NONE`, `DB_BACKUP`, and `DATAGUARD`, with `NONE` as the default for a new container database. Do not use the DB Home-specific `VM_CLUSTER_NEW` value for a CDB. For `cloud_db_homes_configuration[*].source`, the upstream contract documents `NONE`, `DB_BACKUP`, and `VM_CLUSTER_NEW`, with a default of `VM_CLUSTER_NEW`. Collect source-specific restore or Data Guard fields only for the selected source. Collect backup policy, character sets, KMS/Vault, initial PDB, and tags only when relevant.

| Required attributes | Optional attributes |
| --- | --- |
| `db_home_id`, `source`, exactly one of `database.admin_password` or `database.admin_password_secret_id`, `database.db_name` | Top-level: `key_store_id`, `db_version`, `kms_key_id`, `kms_key_version_id`. Database: `backup_id`, `backup_tde_password`/`backup_tde_password_secret_id`, `character_set`, `database_admin_password`/`database_admin_password_secret_id`, `database_software_image_id`, `db_backup_config` (including `vpc_password_secret_id` where supported), `db_unique_name`, `db_workload`, tags, encryption-key details (including `hsm_password_secret_id` where supported), `freeform_tags`, `is_active_data_guard_enabled`, KMS/key-store values, `ncharacter_set`, `pdb_name`, `pluggable_databases`, `protection_mode`, `sid_prefix`, source-database/encryption/wallet values, `tde_wallet_password`/`tde_wallet_password_secret_id`, `transport_type`, `vault_id` |

## Pluggable Database

For each PDB map key, require `container_database_id` and `pdb_name`. The container reference may be a local CDB key, an `exadata_database_dependency.databases` key, or an existing literal CDB OCID. Validate a prior-apply dependency's `id` through OCI MCP; validate same-apply producer keys and output shape locally. Collect PDB creation details only for clone/refresh workflows. Supported password fields have matching `*_secret_id` alternatives; use a Vault secret OCID or `secrets_dependency` key instead of plaintext where possible.

| Required attributes | Optional attributes |
| --- | --- |
| `container_database_id`, `pdb_name` | `container_database_admin_password`/`container_database_admin_password_secret_id`, `defined_tags`, `freeform_tags`, `kms_key_version_id`, `pdb_admin_password`/`pdb_admin_password_secret_id`, `pdb_creation_type_details` (including supported `dblink_user_password_secret_id` and `source_container_database_admin_password_secret_id`), `should_create_pdb_backup`, `should_pdb_admin_account_be_locked`, `tde_wallet_password`/`tde_wallet_password_secret_id` |

When `pdb_creation_type_details` is supplied, require its `creation_type` and `source_pluggable_database_id`; its remaining clone and refresh attributes are optional. A source PDB reference may be a literal existing PDB OCID or a key in `exadata_database_dependency.pluggable_databases` when the approved upstream contract accepts it. Validate an existing PDB through OCI MCP; validate a same-apply dependency key and producer shape locally.
