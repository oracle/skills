# Terraform source and project integration

## Canonical source

Use this exact module source:

```hcl
source = "git::https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database.git//exadata-database?ref=<release-tag-or-commit-sha>"
```

Default to `ref=main`. Use a release tag or immutable commit SHA only when the user explicitly provides one; do not request approval for `main`. The upstream module currently requires Terraform `>= 1.5.0`.

Canonical upstream folder path for this skill: `https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database/tree/main/exadata-database`.

## Existing project

Reuse compatible existing OCI providers, aliases, required-provider constraints, backend, variables, module naming, and secret-injection approach. Do not add a duplicate provider, backend, or Exadata module block. Extend the existing module's configuration object when it already manages the requested resource family.

When the approved upstream revision supports them, pass `exadata_database_dependency` for same-apply or previously created Exadata resources and `secrets_dependency` for OCI Vault secret references. Use resource logical keys in supported parent fields, and use `*_secret_id` fields for Vault-backed credentials. These IDs/keys are references; never put the corresponding secret values in Terraform files. Protect Terraform state because the upstream module resolves Vault contents during Terraform operations.

## New project baseline

Create only `main.tf`, `variables.tf`, and `terraform.tfvars` in the user-selected directory. Use the existing project's authentication method where available; otherwise use an API-key provider baseline. Keep private key paths—not contents—in variables. Omit `private_key_password` and all database, wallet, or clone secret values from `terraform.tfvars`; declare literal secret variables sensitive and document the chosen secure injection path. A supported `*_secret_id` value or `secrets_dependency[*].id` is a Vault reference, not a secret value.
