# File mapping

## Module block

Use one block, with only the requested configuration inputs and dependency maps. Keep the Exadata Infrastructure input as the full top-level object, not a flattened map:

```hcl
module "exadata_database" {
  source = "git::https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database.git//exadata-database?ref=main"

  default_compartment_id                      = var.default_compartment_id
  compartments_dependency                     = var.compartments_dependency
  exadata_database_dependency                 = var.exadata_database_dependency
  network_dependency                          = var.network_dependency
  secrets_dependency                          = var.secrets_dependency
  subscription_dependency                     = var.subscription_dependency
  cloud_exadata_infrastructures_configuration = var.cloud_exadata_infrastructures_configuration
  cloud_vm_clusters_configuration             = var.cloud_vm_clusters_configuration
  cloud_db_homes_configuration                = var.cloud_db_homes_configuration
  databases_configuration                     = var.databases_configuration
  pluggable_databases_configuration           = var.pluggable_databases_configuration
}
```

Confirm every selected argument against the approved revision's `variables.tf`; the example is a wiring pattern, not permission to include unavailable values.

After the user selects a same-apply network producer—or supplies a key that unambiguously resolves to it—for relevant inputs, connect its documented network-dependency output directly in `main.tf` instead of using a literal-only `var.network_dependency` value:

```hcl
network_dependency = module.networking.flat_map_of_provisioned_networking_resources
```

Use this output only when the producer documents that it matches the ExaDB-D `network_dependency` shape. In `cloud_vm_clusters_configuration`, set only the selected producer-backed inputs to exact keys from the producer's `subnets` or `network_security_groups` maps. Preserve any user-supplied subnet or NSG OCID as that field's literal value; a producer output must not replace it. Keep these HCL output references in `main.tf`; Terraform expressions do not belong in `terraform.tfvars`.

For a same-apply Exadata producer, connect its documented dependency output directly to `exadata_database_dependency` in `main.tf`:

```hcl
exadata_database_dependency = module.exadata_producer.cloud_exadata_database_resources
```

`cloud_exadata_database_resources` is the upstream module's minimal dependency output. Confirm the producer exposes a non-null output (`enable_output` is not `false`) and validate the required resource map and logical keys locally. If the producer output is null or lacks the requested map/key, stop and ask for the correct producer output or dependency entry. For a producer from an earlier apply, supply the same object shape with literal resource `id` values and validate them through OCI MCP. The implementation prefers a local resource when the same key also exists in a local configuration map, so keep local and external keys distinct.

For Vault-backed credentials, pass the secret dependency map through the module block and use either a Vault secret OCID or a key from that map in the resource's `*_secret_id` field. The map entry's `id` is a secret reference, not secret contents.

```hcl
secrets_dependency = {
  CDB_ADMIN = { id = "ocid1.vaultsecret..." }
}
```

For `cloud_exadata_infrastructures_configuration`, preserve the nested object shape from the upstream module contract:

```hcl
cloud_exadata_infrastructures_configuration = {
  cloud_exadata_infrastructures = {
    EXAINFRA = {
      display_name = "..."
      shape        = "Exadata.X11M"
    }
  }
}
```

For the full Exadata chain, preserve the nested object and map structure for each layer:
The subnet OCIDs below illustrate already-existing network resources. If a network module is also declared, ask the user which source to use only when a subnet or requested NSG has neither an explicit OCID nor an unambiguous producer key; use same-apply output wiring above only for producer-backed inputs.

```hcl
cloud_vm_clusters_configuration = {
  EXAVM = {
    # This may be a key in the local infrastructure map or in
    # exadata_database_dependency.cloud_exadata_infrastructures.
    exadata_infrastructure_id = "EXAINFRA"
    backup_subnet_id          = "ocid1.subnet..."
    cpu_core_count            = 8
    display_name              = "..."
    gi_version                = "..."
    hostname                  = "..."
    ssh_public_keys           = ["<literal-public-key>"]
    subnet_id                 = "ocid1.subnet..."
  }
}

cloud_db_homes_configuration = {
  EXADBHOME = {
    vm_cluster_id = "EXAVM"
    source        = "VM_CLUSTER_NEW"
  }
}

databases_configuration = {
  EXACDB = {
    db_home_id = "EXADBHOME"
    source     = "NONE"
    database = {
      admin_password_secret_id = "CDB_ADMIN"
      db_name                  = "..."
    }
  }
}

pluggable_databases_configuration = {
  EXAPDB = {
    container_database_id = "EXACDB"
    pdb_name              = "..."
  }
}
```

## Files

- `main.tf`: Terraform and OCI provider blocks, the module source/wiring, and no secret values.
- `variables.tf`: typed module inputs copied from the approved upstream `variables.tf` only as needed. Mark secret variables `sensitive = true`.
- `terraform.tfvars`: validated literal OCIDs and logical keys, region, topology, shapes, tags, and optionally literal public keys. A `*_secret_id` value or `secrets_dependency[*].id` is a Vault reference and may be stored according to the project's configuration practice; never store the password, TDE wallet value, token, private-key contents, or secret bundle content. Never include Terraform expressions or functions such as `file()`, `${...}`, `path.module`, or `templatefile()`.

## Repository-local SSH public-key files

When resolving a repo-local SSH public-key file, keep the expression in `main.tf`, not `terraform.tfvars`. If the input variable otherwise requires `ssh_public_keys`, declare it optional with an empty-list default and merge the resolved key into the matching VM-cluster object at module wiring:

```hcl
cloud_vm_clusters_configuration = {
  for key, cluster in var.cloud_vm_clusters_configuration :
  key => key == "VM_CLUSTER_KEY" ? merge(cluster, {
    ssh_public_keys = [trimspace(file("${path.module}/ssh-keys/example_public.pem"))]
  }) : cluster
}
```

Use the actual stable VM-cluster key and verified repository-relative path; do not invent either value.

For the ExaDB-D dependency chain, retain stable logical keys across local configurations and `exadata_database_dependency`: infrastructure to VM Cluster to DB Home to CDB to PDB. For a VM Cluster, `exadata_infrastructure_id` may reference a local infrastructure key or an `exadata_database_dependency.cloud_exadata_infrastructures` key; Terraform resolves the selected key to its ID. DB Home, CDB, and PDB parent fields likewise accept local or supported external dependency keys. Do not ask for or guess a not-yet-created OCID, and do not omit a required parent reference. For password inputs, use a matching `*_secret_id` field with a Vault secret OCID or `secrets_dependency` key; never put secret contents in Terraform files. For network inputs, preserve and OCI-validate every explicit OCID. When an input has no explicit source and a same-apply network producer is available, ask the user whether to use that producer or provide an existing-resource OCID; use producer keys only after the user chooses them. Do not generate or modify prerequisite network or IAM resources; validate the VM Cluster's subnet/NSG relationships from the declared producer configuration as described in `validation.md`, while treating routes and connectivity as non-blocking deployment context in `reference.md`.
