Build OCI Networking Landing Zones Terraform for Databases
=========================================================

This database-scoped skill generates or updates Terraform network configuration
for OCI database provisioning and operations. It publishes only the subset of
networking operations and resources needed for DB use cases, using the module:
https://github.com/oci-landing-zones/terraform-oci-modules-networking

It supports VCNs, subnets, route tables, internet/NAT/service gateways,
security lists and rules, network security groups and rules, and ZPR security
attribute assignments. It does not manage ZPR policies or use direct OCI
provider resources as substitutes for unsupported module features.

How this skill works
--------------------

1. Applies the DB scope and skill-selection rules below, then inspects the
   target Terraform project before making changes.
2. Checks module-support.md to confirm the requested capability is supported.
3. Collects required inputs from the matching input-collection.md section.
4. Asks whether the user wants documented optional parameters, then validates
   the completed inputs with validation.md.
5. Uses terraform-sources.md and main-tf-map.md to make the smallest safe
   configuration change.
6. Does not install or run Terraform. It hands off Terraform validation, plan,
   and apply to the customer pipeline for review and execution.

How to use
----------

Use this skill directly for supported OCI networking Terraform changes when
the request or established conversation context concerns database provisioning
or operations, or the user explicitly supplies a DB use case. No additional
scope confirmation is needed for those requests.

When there is no DB context, check the available skills and prefer another
networking skill that covers the request. If none is available, explain that
this database-team skill covers only a subset of OCI networking resources
needed for DB provisioning and operations, and ask the user to confirm using
that limited scope. Wait for an affirmative answer before inspecting the
target, collecting networking inputs, validating OCI resources, or generating
configuration through this skill. Stop if declined; reuse confirmation already
given for the same request and scope.

DB context or fallback confirmation does not expand the supported resources
listed in module-support.md. The skill does not cover the upstream module's
full networking capabilities.

After loading, the agent reads `SKILL.md` first and follows its reference-routing
workflow: confirm support, collect inputs, ask about optional parameters,
validate supplied resources through read-only OCI API MCP commands when
available, then generate the smallest compatible change. The agent must not
run or install Terraform; the customer pipeline must review and run Terraform
validation, plan, and apply stages.

The skill is additive by default. It preserves existing project layout and
pipeline behavior. Updates, removals, replacements, and deletion requests
require the extra lifecycle checks in lifecycle-safety.md.

Reference files
---------------

module-support.md
  The DB-scoped resource allowlist, upstream support checks, and rejection
  wording for unsupported requests.

input-collection.md
  Required and optional input checklists for VCNs, subnets, routes, gateways,
  security lists, NSGs, and ZPR security-attribute assignment.

terraform-sources.md
  The canonical Git module source, pinning guidance, and safe existing-project
  integration rules.

validation.md
  The read-only OCI API MCP and structural validation contract.

main-tf-map.md
  Rules for placing new VCNs under `vcns` and injecting resources into an
  existing VCN through `inject_into_existing_vcns`.

lifecycle-safety.md
  Additional guardrails for updates, removals, replacements, and deletion.

Quick reference flow
--------------------

request -> DB scope and skill selection (confirmation when required) ->
module-support.md -> relevant input-collection.md section +
terraform-sources.md -> validation.md -> main-tf-map.md -> generate safely

For lifecycle changes, read lifecycle-safety.md before collecting inputs and
apply the state checks in validation.md before proposing a configuration change.
