# Validation contract

Read only after all required inputs and optional choices are collected. Never generate usable configuration with a missing, `null`, empty, malformed, unresolved, or known-invalid supplied value.

## Contents

- OCI MCP live reads for existing resources
- Common input rules and identifier validation matrix
- Dependency readiness
- Cloud VM Cluster infrastructure reference
- Cloud VM Cluster network relationships
- Configuration validation scope
- DB Home
- Container Database
- Pluggable Database
- Lifecycle gate

## OCI MCP live reads for existing resources

This skill covers ExaDB-D only. Use `db cloud-vm-cluster get --cloud-vm-cluster-id <OCID>` for every Cloud VM Cluster read. `db vm-cluster get` is outside this skill's ExaDB-D command set. Use resource-specific network and IAM reads only to validate those inputs when they are supplied to the module.

For supplied IDs that refer to existing OCI resources, inspect the available tool inventory for both OCI MCP tools: `get_oci_command_help` and `run_oci_command`. If either tool is absent or cannot be invoked for a required existing-resource read, stop and tell the user that OCI MCP validation for that ID is unavailable. Do not fall back to the local OCI CLI, shell commands, provider data sources, guesses, or unverified configuration. Resources produced by a network module in the same Terraform configuration are handled by the same-apply producer path below and do not need pre-generation OCI reads.

For every OCI API call:

1. Call `get_oci_command_help` for the exact command before its first use in the request.
2. Call `run_oci_command` with only the text after `oci`; never pass `oci`, `--profile`, `--auth`, credentials, or write flags.
3. Treat a successful response for the exact supplied ID as valid. Treat not found, forbidden, authentication failure, a different returned ID, or a service error as a validation failure. Stop and ask for corrected ID/access.
4. Preserve supported map-key references. Validate a module-local key structurally. For an existing external resource, resolve its output to a literal `id` and validate that ID through OCI MCP. For a network producer in the same Terraform configuration, preserve its documented output expression and validate the producer structure and keys locally; do not attempt to resolve an unknown `id`.

## Common input rules

- Validate every required attribute for every supplied map entry: it must be present and non-null. String values must also be non-empty; lists must be non-empty where required.
- Validate every optional attribute that is supplied: it must be non-null and match its declared type, enum, format, and source-specific constraints. Do not silently omit an invalid optional value.
- Require an effective compartment only for Cloud Exadata Infrastructure and Cloud VM Cluster resources. Resolve it from the relevant resource-level `compartment_id`, the selected infrastructure's compartment for a VM Cluster, or `default_compartment_id`, following the upstream implementation's precedence. A compartment value may be a compartment OCID, the tenancy OCID for the root compartment, or a key in `compartments_dependency`. Do not require or validate a compartment input for DB Home, CDB, or PDB objects: those object types do not take one, and the Exadata wrapper does not pass `default_compartment_id` into the common database child module.
- Validate literal OCIDs for existing resources with the resource-specific OCI MCP command. Before resolving any key, confirm that the approved upstream object type and implementation support that key shape. For a local producer or dependency-map value produced in the same apply, confirm the producer output shape and key locally, preserve the HCL output reference, and do not call OCI MCP for an unknown ID. For a dependency produced by a previous apply, resolve its non-empty `id` and validate that ID with the same resource-specific command.
- Validate module-local DB Home → CDB → PDB references against the corresponding declared configuration map. Do not call OCI MCP for a resource that this database-layer configuration will create in the same apply.
- For every `*_secret_id` field, accept only an OCI Vault secret OCID or a key in `secrets_dependency`. Require the key to exist and its `id` to be non-empty; for a prior-apply secret, OCI-validate metadata without retrieving the bundle, and for a same-apply secret producer, validate the output shape/key locally without requiring its unknown ID.
- Treat password contents as secrets. Never request their plaintext, put them in files, or send them to OCI MCP. For literal values, confirm the project's secure injection path. For `*_secret_id` fields, validate only the Vault reference or dependency key; let the upstream module retrieve and validate the resolved credential during Terraform operations without exposing its value.

## OCI identifier validation matrix

| Supplied value | Required OCI MCP read |
| --- | --- |
| Compartment or tenancy OCID selected as the effective compartment for Cloud Exadata Infrastructure/Cloud VM Cluster, including the selected `compartments_dependency[*].id` or a prior-apply dependency entry's `compartment_id` | `iam compartment get --compartment-id <OCID>` |
| Existing client/backup subnet OCID or existing `network_dependency.subnets[*].id` | `network subnet get --subnet-id <OCID>` |
| Existing NSG OCID or existing `network_dependency.network_security_groups[*].id` | `network nsg get --nsg-id <OCID>` |
| Literal existing ExaDB-D Cloud Exadata Infrastructure ID | `db cloud-exa-infra get --cloud-exa-infra-id <OCID>` |
| Literal existing ExaDB-D Cloud VM Cluster ID | `db cloud-vm-cluster get --cloud-vm-cluster-id <OCID>` |
| Literal existing DB Home ID | `db db-home get --db-home-id <OCID>` |
| Literal existing Container Database ID | `db database get --database-id <OCID>` |
| Literal existing Pluggable Database ID | `db pluggable-database get --pluggable-database-id <OCID>` |
| Existing resource ID in `exadata_database_dependency` | Use the matching resource-specific get command above; no live read for an ID produced in this same apply. |
| Existing Vault secret OCID used by a `*_secret_id` field or prior-apply `secrets_dependency[*].id` | Confirm the current Vault secret metadata get command through OCI MCP and read metadata only. Never retrieve or expose secret bundle content. For a same-apply secret producer, validate its output shape and key locally and do not require its unknown ID. |
| KMS key/key-version, Vault, backup, source database, or clone source ID | Confirm the resource's current OCI CLI get command through `get_oci_command_help`, then read the exact ID. |
| Subscription ID or dependency ID | Confirm the currently supported subscription read/list command with `get_oci_command_help`; validate that the exact supplied ID belongs to the authenticated tenancy/region. |

## Dependency readiness

A successful get call proves only that an ID exists. For existing resources used downstream, the OCI MCP response must also show that the resource is usable. Same-apply network and Exadata producers are validated from their declared configuration/output shape and passed as Terraform outputs; their generated IDs are checked during the normal plan/apply flow.

| Downstream configuration | Referenced resource | Required validation |
| --- | --- | --- |
| Existing Cloud VM Cluster used by a DB Home | Cloud VM Cluster and its parent Cloud Exadata Infrastructure | `db cloud-vm-cluster get` must return the exact cluster ID in `AVAILABLE`; read its parent with `db cloud-exa-infra get` and require the exact infrastructure ID in `AVAILABLE`. |
| `cloud_db_homes_configuration[*].vm_cluster_id` or `db_system_id` | Existing Cloud VM Cluster | `db cloud-vm-cluster get` must return the exact ID in `AVAILABLE`. |
| `databases_configuration[*].db_home_id` | Existing DB Home | Its OCI MCP get response must return the exact ID in `AVAILABLE`. |
| `pluggable_databases_configuration[*].container_database_id` | Existing Container Database | Its OCI MCP get response must return the exact ID in `AVAILABLE`. |
| Clone, backup, Vault, KMS, subscription, or network reference | Existing external resource | Use its documented read response to confirm the exact ID and its service-specific ready/usable state before using it. |

Apply this distinction to every reference:

- **Literal OCID or output for an existing external resource:** resolve it through OCI MCP and require the listed usable state. Reject `CREATING`, `PROVISIONING`, `UPDATING`, `TERMINATING`, `TERMINATED`, `FAILED`, `INACTIVE`, or any state other than the required ready state. If the response does not contain a lifecycle/availability field, do not assume readiness; obtain the resource's current documented readiness signal through OCI MCP or stop.
- **Local map key:** permit it for the Exadata Infrastructure → VM Cluster → DB Home → CDB → PDB chain. Require the producer key to exist in the current configuration, retain the module's built-in key reference (never replace it with an OCID), and ensure it precedes the consumer. Terraform will then create the ordering edge in the same apply.
- **`exadata_database_dependency` key:** permit it for a resource type supported by that map. If its object comes from a module in the current apply, validate the producer's output shape and key locally and preserve the output expression; do not require the generated ID before apply. If the map comes from an earlier apply, require a non-empty literal `id` and apply the resource-specific OCI existence-and-readiness check. For infrastructure, VM Cluster, and DB Home entries, a supplied `compartment_id` must already be a resolved compartment/tenancy OCID. OCI-validate a prior-apply `compartment_id` only when it is selected as the effective compartment; do not read a same-apply output's unknown ID.
- **Same-apply network producer output:** require a network producer declared in the current Terraform configuration, confirm the documented output has the ExaDB-D `network_dependency` shape, preserve its output expression in HCL, and validate the selected subnet/NSG keys and relationships from the producer's declared configuration. Do not resolve or OCI-read its not-yet-created IDs; Terraform carries the dependency and validates resource creation during plan/apply.
- **Previously applied external module or remote Terraform output:** resolve the resulting literal ID and apply the same OCI MCP existence-and-readiness check as for a literal OCID.
- **Mismatch:** if the resource exists but is not usable, stop and tell the user which reference is not ready. Do not generate a workaround, bypass the dependency, or promise a retry will succeed.

## Cloud VM Cluster infrastructure reference

For every `cloud_vm_clusters_configuration` entry, require `exadata_infrastructure_id` to resolve to the intended Cloud Exadata Infrastructure. The upstream `SPEC.md` declares this attribute optional in the object type, but the module implementation resolves it unconditionally and passes the result to the DB-server lookup and Cloud VM Cluster resource. It does not infer which infrastructure to use.

- **Same-module infrastructure producer:** accept a key present in `cloud_exadata_infrastructures_configuration.cloud_exadata_infrastructures`. Check the key locally and preserve it as `exadata_infrastructure_id`. Do not request a not-yet-created OCID or call OCI MCP for that producer; Terraform resolves the resource ID during apply. If several infrastructures are declared, collect which key each VM Cluster should use.
- **External or same-apply infrastructure dependency:** accept a key present in `exadata_database_dependency.cloud_exadata_infrastructures`. Check the dependency map shape and key. For an output produced in the current apply, do not request or OCI-read its unknown ID. For an existing resource from an earlier apply, validate the entry's literal `id` as an existing Cloud Exadata Infrastructure and require it to be `AVAILABLE`.
- **Existing infrastructure:** require its literal OCID and use `db cloud-exa-infra get --cloud-exa-infra-id <OCID>` to confirm the exact ID and `AVAILABLE` state.
- **No reference or unresolved key:** stop before generation. Do not omit the attribute or guess which infrastructure the cluster should use.

If the key exists in both the local infrastructure map and `exadata_database_dependency.cloud_exadata_infrastructures`, the upstream implementation resolves the local resource first. Do not infer that the dependency entry will win; ask for a distinct key if the user intends the external resource.

## Cloud VM Cluster network relationships

Choose the source separately for the client subnet, backup subnet, and each requested NSG. A literal OCID already supplied in the request or target configuration is authoritative: validate and use that exact value, even if a same-apply network producer is present. Never silently replace it with a producer key or output. A supplied key selects a same-apply producer only when it matches that producer's documented output key and no other configured source could resolve it. If the key is ambiguous, ask which source the user intends. If a required subnet has neither an OCID nor an unambiguous key and a network producer is available, ask whether to use that producer or an existing resource OCID. Ask about optional NSGs only when the user wants them configured. Mixed sources are allowed; validate each value using its own provenance.

### Existing network resources

For literal OCIDs or dependency entries for resources that already exist, read the subnets and NSGs through OCI MCP:

- The client and backup subnet OCIDs must be different.
- Their `vcn_id` (or `vcnId`) values must match.
- Compare each non-null subnet `availability_domain` (or `availabilityDomain`) with the effective Exadata Infrastructure availability domain. A null subnet availability domain means the subnet is regional and is compatible across availability domains. For an existing infrastructure, use its `availability_domain` from `db cloud-exa-infra get`; for a same-module infrastructure, use its supplied `availability_domain`. If the effective AD cannot be determined from available inputs, do not assume an AD-specific subnet is compatible. Obtain a determinate AD or use regional subnet(s).
- For each supplied `nsg_ids` entry, read the NSG and require its `vcn_id`/`vcnId` to match the client subnet VCN. For each `backup_network_nsg_ids` entry, require its NSG VCN to match the backup subnet VCN.
- Require each existing subnet and NSG to be usable. If an ID is unresolved, the networks differ, a subnet ID is reused, an AD-specific subnet is incompatible, or an NSG belongs to another VCN, stop and identify the failed relationship.

Use `network subnet get --subnet-id <OCID>` and `network nsg get --nsg-id <OCID>` for these existing-resource reads.

### Network resources produced in the same Terraform configuration

Use this same-apply producer path only after the user selects it directly or supplies a key that unambiguously resolves to its documented output. Then use the producer's configuration as the source of truth for that selected value:

- Require the producer's declared configuration and documented output. For the OCI Landing Zones Networking module, use `flat_map_of_provisioned_networking_resources` when its shape matches the ExaDB-D `network_dependency` input. Pass that output directly to `network_dependency` in HCL; keep module-output expressions out of `.tfvars`.
- For selected producer-backed values only, set `subnet_id`, `backup_subnet_id`, `nsg_ids`, or `backup_network_nsg_ids` to the exact producer keys under `subnets` or `network_security_groups`. Confirm those keys exist in the producer's configuration/output shape. Do not request the generated OCIDs. Keep any explicit OCID in its corresponding VM Cluster field unchanged.
- From the producer configuration, verify that client and backup keys identify distinct subnet declarations under the same VCN; compare any subnet `availability_domain` values with the effective Exadata Infrastructure AD; and verify each selected NSG is declared under the VCN corresponding to its subnet. A subnet with no AD value is regional when that is the producer module's documented behavior.
- For an existing Exadata Infrastructure, use the validated AD. For an infrastructure created in this same configuration, use its supplied AD; if its effective AD is unknown and either subnet is AD-specific, require a determinate AD or choose regional subnet(s).
- Do not call OCI MCP for the producer's unknown subnet or NSG IDs and do not block configuration generation on their pre-apply existence/readiness. Terraform's module-output references carry the dependency; resource validity is checked during plan/apply.

If the user chooses an existing resource, or the network producer is not declared in the current configuration, use the live-read path for the supplied OCID. If the producer is present but the user has not chosen it for an input without an explicit source, ask which source they want. If the user chooses the producer but its selected keys or VCN/AD relationships cannot be established from the configuration, request the missing network configuration details; do not replace an explicit OCID or silently choose another source.

When a VM Cluster combines existing OCIDs with same-apply producer keys, validate each existing resource through OCI MCP and validate each producer-backed resource from its declared configuration. Then check relationships across both sources using the existing resources' returned VCN/AD fields and the producer's declared VCN/AD references: the client and backup subnets must share a VCN, AD-specific subnets must be compatible, and each supplied NSG must match its corresponding subnet's VCN. If the available information cannot establish a relationship, pause for the missing network details; do not silently treat it as valid.

Do not expand either path into route-table, gateway, security-rule, or Object Storage readiness checks; those remain deployment context in `reference.md`.

## Configuration validation scope

- Before generating a standalone `cloud_exadata_infrastructures_configuration`, validate its effective compartment (including a tenancy OCID for the root compartment), availability domain, and requested service shape/capacity where OCI exposes a read-only validation. Do not require, collect, or validate VCN, subnet, route, NSG, or Object Storage identifiers: they are not inputs to the infrastructure object.
- Before generating `cloud_vm_clusters_configuration`, validate its required and supplied configuration inputs, the effective infrastructure reference, and client/backup subnet and NSG relationships. Live-read existing network IDs; after the user selects a same-apply producer, structurally validate it and wire its output into `network_dependency`. Do not require route, gateway, security-control, or Object Storage readiness evidence beyond the IDs represented in the object.
- Before creating a DB Home, require the applicable parent reference. For a VM Cluster target, accept a local VM Cluster key, an `exadata_database_dependency.cloud_vm_clusters` key, or a literal OCID. For an existing resource, OCI MCP must confirm the Cloud VM Cluster is `AVAILABLE`; for a same-apply producer key/output, require the producer key to exist locally. DB Home objects do not take `compartment_id`.
- Before creating database-layer resources, validate their supplied configuration inputs and references. Do not request or validate operational identifiers that are not inputs to the requested object.
- Treat deployment prerequisites described in `reference.md` as informational only; do not block configuration generation on them.

## DB Home

For every `cloud_db_homes_configuration` entry:

- Validate every supplied optional field as non-null and type-correct. For the normal `VM_CLUSTER_NEW` path, accept `vm_cluster_id` as a local VM Cluster key, an `exadata_database_dependency.cloud_vm_clusters` key, or a literal OCID. Require local or same-apply producer keys to exist in the corresponding map; for a prior-apply dependency or literal OCID, require OCI MCP to confirm the Cloud VM Cluster is `AVAILABLE`.
- Validate supplied `db_system_id`, `database_software_image_id`, `kms_key_id`, `kms_key_version_id`, backup IDs, Vault IDs, and every other literal OCI reference through their dynamically confirmed OCI MCP get command. The DB Home object has no `compartment_id` input.
- Validate `source` as `NONE`, `DB_BACKUP`, or `VM_CLUSTER_NEW`; enforce source-specific input combinations using the approved upstream `SPEC.md` and provider help.
- When the legacy inline `database` object is supplied, require exactly one of `admin_password` or `admin_password_secret_id`. A secret ID may be a Vault secret OCID or `secrets_dependency` key. Never expose the secret value. Validate supplied DB names, versions, character sets, backup settings, KMS/encryption references, and all nested optional fields against the approved module/provider contract.

## Container Database

For every `databases_configuration` entry:

- Require non-null, non-empty `db_home_id`, `source`, and `database.db_name`, plus exactly one nonempty credential source: `database.admin_password` or `database.admin_password_secret_id`. Do not expose a password or read secret bundle content; confirm the secret reference is a Vault secret OCID or `secrets_dependency` key. For a Vault-backed credential, rely on the upstream module's resolved-secret policy validation during Terraform operations.
- Validate `db_home_id` as a local DB Home key, an `exadata_database_dependency.database_homes` key, or an existing literal DB Home ID. Require a same-apply producer key to exist locally; require OCI MCP to confirm prior-apply or literal IDs are `AVAILABLE`. Validate `source` and all source-specific restore/Data Guard combinations through the approved module/provider contract. DB Home/CDB objects do not take a compartment input.
- Require `database.db_name` to start with a letter, contain only letters, digits, or underscores, and be at most 8 characters.
- Validate all supplied optional top-level and nested values. In particular, validate literal backup, source-database, KMS, key-version, key-store, Vault, and encryption-location identifiers with OCI MCP; validate booleans, backup-policy enums, character sets, tags, and names locally against the documented contract.

## Pluggable Database

For every `pluggable_databases_configuration` entry:

- Require non-null, non-empty `container_database_id` and `pdb_name`.
- Validate `container_database_id` as a local CDB key, an `exadata_database_dependency.databases` key, or an existing literal Container Database ID. Require a same-apply producer key to exist locally; require OCI MCP to confirm prior-apply or literal IDs are `AVAILABLE`. Validate every supplied `kms_key_version_id` and existing clone-source ID through OCI MCP. A PDB object has no compartment input.
- Validate `pdb_name` against the provider's current naming rule through approved documentation/help before generation. Reject a PDB name that equals its container database name when both are known.
- When `pdb_creation_type_details` is supplied, require non-null `creation_type` and `source_pluggable_database_id`; accept the supported literal OCID or `exadata_database_dependency.pluggable_databases` key, using a live OCI read only for an existing prior-apply resource. Validate clone/refresh options against the approved contract.
- For each supplied password field, allow its matching `*_secret_id` alternative and reject a nonempty literal paired with a nonempty secret reference. Do not expose `container_database_admin_password`, `pdb_admin_password`, TDE-wallet, source-container, or database-link secrets. For Vault-backed fields, rely on the upstream module to validate resolved secret content and policy during Terraform operations.

## Lifecycle gate

For an update, deletion, recovery, or replacement, inspect accessible local Terraform state read-only and require the exact address to exist. Then validate the resource's literal OCI ID using the matching OCI MCP get command before proposing the change. If state ownership or the OCI read cannot be confirmed, stop. Do not import, adopt, replace, or alter state.

For an existing Cloud VM Cluster, its matching get command is `db cloud-vm-cluster get --cloud-vm-cluster-id <OCID>`.
