---
name: build-oci-exadata-database-main-tf
description: "Generate or update Terraform configuration only for OCI Exadata Database Service on Dedicated Infrastructure (ExaDB-D) with the upstream `oci-landing-zones/terraform-oci-modules-oracle-database/tree/main/exadata-database` folder. Use for Cloud Exadata Infrastructure, Cloud VM Clusters, DB Homes, Container Databases, and Pluggable Databases. Use OCI MCP live reads for existing-resource IDs; use same-apply network outputs only after user selection or an unambiguous producer key, and validate their structure locally. Never deploy, run Terraform, or gate configuration generation on operational deployment prerequisites. Use the ExaDB-D Cloud VM Cluster CLI command for cluster reads. Explain relevant VCN, subnet, route, security-control, and Object Storage requirements as non-blocking deployment context only. Never create IAM or network prerequisite resources."
---

# Build OCI Exadata Database Terraform

Generate ExaDB-D resource configurations only. This skill does not support Exadata Cloud@Customer. Default to additive-only changes. Never invent a module path, input name, resource model, or prerequisite value. Never create or remediate IAM, API keys, VCNs, subnets, route tables, gateways, NSGs, or Object Storage connectivity. Do create only the ExaDB-D resource families supported by the module: Cloud Exadata Infrastructure, Cloud VM Clusters, DB Homes, Container Databases, and Pluggable Databases. For an existing Cloud VM Cluster, use `oci db cloud-vm-cluster get --cloud-vm-cluster-id <OCID>`. Never mutate, replace, rename, move, or delete an existing resource unless the user explicitly and unambiguously requests that exact change. Never install or execute Terraform.

## Required workflow

1. Inspect the target before writing.
   - Inspect the project root, Terraform files, provider/backend setup, established layout, and any existing module blocks.
   - For an update, recovery, removal, or deletion, inspect accessible local Terraform state read-only for the exact state address. Never modify state or run Terraform state commands.
   - Treat it as an existing project when a project or configuration is in scope. Otherwise ask for a target directory; do not hardcode one or overwrite unrelated files.
   - Read [references/module.md](references/module.md) first. If the request is outside the module's five resource families, say: **"The Terraform module for `<capability>` is not supported by `oci-landing-zones/terraform-oci-modules-oracle-database/tree/main/exadata-database`."**
   - Read [references/lifecycle-safety.md](references/lifecycle-safety.md) for any non-additive request.

2. Collect inputs in dependency order.
   - Read [references/reference.md](references/reference.md) before collecting inputs. Treat it as informational deployment context, not a generation gate.
   - Validate only values supplied by, or required in, the requested module object. Never request VCN, subnet, route, NSG, or Object Storage values for a standalone `cloud_exadata_infrastructures_configuration`. Do not block generation for any operational deployment prerequisite that is not a requested-object input.
   - Read the applicable sections in [references/input-collection.md](references/input-collection.md). Collect tenancy/authentication context first. Collect a compartment only when the requested Cloud Exadata Infrastructure or Cloud VM Cluster needs an effective compartment; DB Homes, CDBs, and PDBs use parent-resource references and do not take a compartment input. Collect VCN/subnet, subscription, SSH-key, Exadata-resource dependency, and Vault-secret dependency values only for the resource families and source modes that use them, in infrastructure → VM cluster → DB home → database → PDB order. If a required subnet or requested NSG has no explicit source and a same-apply network producer is present, ask whether to use that producer or an existing resource OCID. Treat an explicit OCID or an unambiguous producer key as the user's source choice. Honor any explicit OCID exactly: validate and use it, even when a network producer is present. Inspect and wire the producer only; do not create or modify network resources.
   - Before writing resource objects, inspect the approved upstream pin's `README.md`, `SPEC.md`, `variables.tf`, and the relevant wrapper/child implementation. Use the object types in `SPEC.md`/`variables.tf`; use the implementation to confirm how keys are resolved and which wrapper inputs reach child modules. Do not treat an optional field as unsupported merely because an example omits it, and do not infer support from a field name alone.
   - Preserve literal OCIDs and map-key references. Do not infer an OCID, availability domain, database/GI/system version, capacity, or network topology.
   - Ask whether the user wants documented optional inputs only after all required inputs are present. If declined, use documented defaults; never invent optional values.
   - Treat database passwords, TDE wallet passwords, API private-key passwords, and remote-clone credentials as secrets. Never request, write, or echo plaintext password values when an upstream `*_secret_id` field can use an OCI Vault secret OCID or a key in `secrets_dependency`. A secret ID is a reference, not the secret value. For a literal password, use the project's established secure injection mechanism. Upstream reads Vault secret contents during Terraform and the resulting values can be present in Terraform state; keep state encrypted and access restricted.
   - Read [references/terraform-sources.md](references/terraform-sources.md) before writing a module block.

3. Validate before producing usable configuration.
   - Read [references/validation.md](references/validation.md) only after inputs are collected.
   - Apply every non-placeholder rule. OCI MCP live reads are mandatory for supplied IDs of existing resources: pause if the `get_oci_command_help` and `run_oci_command` tools are unavailable or cannot be invoked for those reads. Do not require live reads for IDs produced by a network or Exadata module in the same Terraform configuration; validate the producer output shape and keys locally. Pause for a corrected value when an input is missing or known invalid. Do not claim OCI-side availability, quota, capacity, version compatibility, or IAM access has been verified unless it was actually verified through the required OCI MCP read.
   - For an existing-resource mutation, require confirmed Terraform-state ownership before proposing it.
4. Generate after validation succeeds.
   - Read [references/main-tf-map.md](references/main-tf-map.md).
   - In an existing project, preserve its layout, provider/backend blocks, naming, variables, and secret-handling approach. Make the smallest scoped change; do not add a duplicate module block.
   - In a new project, create exactly `main.tf`, `variables.tf`, and `terraform.tfvars`. Include the OCI provider baseline and module block in `main.tf`; typed declarations in `variables.tf`; only validated non-secret literal values in `terraform.tfvars`. Never place Terraform functions, interpolations, traversals, or dynamic expressions (including `file()`, `templatefile()`, `${...}`, or `path.module`) in a `.tfvars` file. Resolve repository-local public-key files in `main.tf` with a local value or module-argument merge; make the corresponding variable attribute optional when that expression supplies it.
   - Default the module source to `ref=main`. Use a release tag or commit SHA only when the user explicitly provides one; do not ask the user to approve the default.

5. Hand off without execution.
   - Tell the user this upstream module requires Terraform 1.5.0 or later.
   - Provide, but never run: `terraform init`, `terraform validate`, `terraform plan`, and `terraform apply`.
   - Explain that an Exadata operation can take many hours, and the plan must be reviewed before apply. The upstream documentation notes that a later apply may resume after certain transient provisioning conflicts; do not promise that it will.

## Boundaries

- Use only `git::https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database.git//exadata-database?ref=<ref>` for the module source; default `<ref>` to `main` unless the user explicitly provides a release tag or commit SHA. Treat `https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database/tree/main/exadata-database` as the canonical upstream folder path.
- Support only Cloud Exadata Infrastructure, Cloud VM Clusters, DB Homes, Container Databases, and Pluggable Databases. Do not generate IAM, VCN, subnet, route-table, gateway, NSG, or Object Storage prerequisite resources. Do not substitute direct `oci_*` resources or a different module.
- Do not run `terraform`, `tofu`, package-manager, provider-login, OCI write, or install commands.
- Do not create, modify, replace, move, delete, import, or unlock Terraform state; do not create a lock file or `.terraform` directory.
- Do not put private-key material, passwords, tokens, or wallet secrets in `terraform.tfvars`, examples, or repository files.

## Reference routing

| Need at this stage | Read |
| --- | --- |
| Confirm supported capabilities and module contract | [module.md](references/module.md) |
| Confirm deployment prerequisites and network baseline | [reference.md](references/reference.md) |
| Collect resource-family inputs | [input-collection.md](references/input-collection.md) |
| Update, remove, recover, or destroy a resource | [lifecycle-safety.md](references/lifecycle-safety.md) |
| Create the source, provider, or minimal project baseline | [terraform-sources.md](references/terraform-sources.md) |
| Validate values and dependencies | [validation.md](references/validation.md) |
| Map validated values to Terraform files | [main-tf-map.md](references/main-tf-map.md) |
