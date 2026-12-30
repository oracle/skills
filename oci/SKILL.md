---
name: oci
description: Oracle Cloud Infrastructure guidance for designing, operating, and troubleshooting OCI services, including OCI Kubernetes Engine (OKE), OCI Database Cloud Services such as ExaDB-XS, BaseDB, ExaDB-D/ExaCS, and Exadata Cloud@Customer (ExaCC), OCI Internet of Things Platform, OCI Functions deployment and troubleshooting, OCI Exadata Database Service Terraform configuration, OCI IAM Terraform configuration for DB operations, OCI networking Terraform for DB provisioning and operations (or for non-DB requests only when no other applicable networking skill is available and the user confirms this skill's limited scope), OCI Security Zones Terraform configuration for a specifically intended follow-on Database Service operation, and Enterprise AI workflows for OCI Generative AI models, Responses API agents, RAG, cost estimation, governance, private endpoints, hosted agentic applications, and Oracle platform integrations. Use when the user asks about OKE cluster design, Terraform or Resource Manager planning, a database-focused OCI Security Zone recipe or Security Zone, DB-supporting OCI IAM Terraform for compartments, groups, dynamic groups, policies, Identity Domains resources, or eligible group-managed user membership, Exadata Cloud@Customer (ExaCC) inspection or inventory, ExaCC infrastructure, VM cluster networks, VM clusters, maintenance histories, DB servers, unallocated capacity, infrastructure target versions or Grid Infrastructure versions, Cloud Exadata Infrastructure, Cloud VM Clusters, DB Homes, Container Databases, Pluggable Databases, OCI Database Cloud Services such as ExaDB-D/ExaCS, OCI VCNs, subnets, routes, gateways, security lists, NSGs, ZPR security-attribute assignments, OKE incident troubleshooting, Generic VNIC Attachment, Multus, pod networking, node pools, add-ons, ingress, load balancers, OCIR image pulls, Workload Identity, Kubernetes workloads on OCI, OCI IoT domains or digital twins, device publish flows, OCI Functions setup, deployment, invocation, or troubleshooting, OCI Generative AI, Enterprise AI Models, Enterprise AI Agents, governed GenAI applications, agentic workflows, RAG on Oracle Cloud, or OCI Generative AI pricing.
---

# Oracle Cloud Infrastructure Skills

Use this domain for practical Oracle Cloud Infrastructure guidance. Current content covers OCI Kubernetes Engine (OKE): cluster design, operational troubleshooting, Generic VNIC Attachment (GVA), and Multus multi-interface pod validation. It covers OCI Database Cloud Services through service-specific nested skills, including ExaDB-XS, BaseDB, ExaDB-D/ExaCS, and ExaCC. The ExaCC skill provides read-only inventory through the OCI API MCP server for Exadata Cloud@Customer infrastructure, VM cluster networks and VM clusters, maintenance history, DB servers, unallocated capacity, and infrastructure and Grid Infrastructure versions. It covers OCI Internet of Things Platform resource discovery, digital twin lifecycle workflows, device publish flows, and optional MCP-assisted operation. It covers OCI Functions local deployment and diagnosis-first troubleshooting. It includes a constrained Terraform configuration generator for Security Zones and recipes only for an explicitly intended follow-on Database Service operation. It also includes a constrained Terraform configuration generator for OCI Exadata Database Service on Dedicated Infrastructure, and one for OCI IAM resources that support DB operations. It also includes a constrained Terraform configuration generator for the database team's supported subset of OCI networking resources for DB provisioning and operations. It also covers Enterprise AI because that work is built around OCI Generative AI, OCI networking, IAM, cost estimation, hosted applications, and OCI platform integrations.

## How to Use This Domain

1. Start with the routing table below.
2. Read only the smallest service file or nested skill that matches the user's task.
3. Prefer official Oracle documentation and live read-only discovery commands before making design or remediation recommendations.
4. Before running commands that create, update, delete, restart, scale, drain, or otherwise mutate OCI or Kubernetes resources, follow the selected service skill's authorization and execution gates.
5. Keep OCI-owned design decisions here, and route database-owned SQL, vector, and Select AI implementation details to `db/features/`.

For an OCI Database Cloud Services request, apply this parent-routing sequence:

1. Identify the database service. If the user did not explicitly name one, list the database-service directories under `oci/database-cloud-services/` (`exadb-xs`, `basedb`, `exadb-d`, and `exacc`) and ask which service they want to use. Do not treat `oci-landing-zone-terraform-module-for-database-operations/` as a database service, and do not assume a default service at this parent-routing level.
2. After the user selects a service, read only that selected service's directory; do not read files from sibling service directories.
3. Load the selected service's `SKILL.md` and follow its service-specific routing, terminology, and safety rules.
4. Treat generic requests such as `create database`, `create VM cluster`, `list databases`, or `create PDB` as requests for the selected service, unless the user explicitly changes services.
5. If the user explicitly names a different database service, return to service selection before reading that service's directory.

This routing is intentionally directory-based so new database services can be added under `oci/database-cloud-services/` without changing the workflow.

## Directory Structure

```text
oci/
├── SKILL.md
├── enterprise-ai/
│   ├── SKILL.md
│   ├── models/
│   ├── agent-workflows/
│   ├── governance/
│   ├── data/
│   ├── cost/
│   └── integrations/
├── database-cloud-services/
│   ├── exadb-xs/
│   │   ├── SKILL.md
│   │   ├── agents/
│   │   └── references/
│   ├── basedb/
│   │   ├── SKILL.md
│   │   ├── agents/
│   │   └── references/
│   ├── exadb-d/
│   │   ├── SKILL.md
│   │   ├── agents/
│   │   └── references/
│   ├── exacc/
│   │   ├── SKILL.md
│   │   ├── agents/
│   │   └── references/
│   └── oci-landing-zone-terraform-module-for-database-operations/
│       ├── terraform-oci-landing-zone-module-security-zone-skill-for-database-operations/
│       │   ├── SKILL.md
│       │   ├── agents/
│       │   └── references/
│       ├── terraform-oci-landing-zone-module-exadata-database-skill/
│       │   ├── SKILL.md
│       │   ├── agents/
│       │   └── references/
│       ├── terraform-oci-landing-zone-module-iam-skill-for-database-operations/
│       │   ├── SKILL.md
│       │   ├── agents/
│       │   └── references/
│       └── terraform-oci-landing-zone-module-networking-skill-for-database-operations/
│           ├── SKILL.md
│           ├── agents/
│           └── references/
├── functions/
│   ├── oci-functions-deploy/
│   │   ├── SKILL.md
│   │   ├── agents/
│   │   ├── references/
│   │   ├── scripts/
│   │   └── tests/
│   └── oci-functions-troubleshoot/
│       ├── SKILL.md
│       ├── agents/
│       └── references/
├── iot-platform/
│   ├── SKILL.md
│   ├── agents/
│   ├── references/
│   ├── scripts/
│   ├── templates/
│   └── tests/
└── oke/
    ├── cluster-design.md
    ├── troubleshooting.md
    ├── gva-node-pools.md
    ├── multus-multihome.md
    ├── skills/
    ├── scripts/
    ├── agents/
    ├── shared/
    ├── examples/
    └── tests/
```

## Category Routing

| Topic                                                                                                                                          | Start With |
|------------------------------------------------------------------------------------------------------------------------------------------------|------------|
| Design or scaffold an OKE cluster, Terraform stack, or OCI Resource Manager stack                                                              | Start with `oci/oke/cluster-design.md`, then load `oci/oke/skills/oke-cluster-generator/SKILL.md` |
| Troubleshoot OKE workloads, pods, services, DNS, add-ons, ingress, load balancers, image pulls, storage, Workload Identity, or cluster access  | Start with `oci/oke/troubleshooting.md`, then load `oci/oke/skills/oke-troubleshooter/SKILL.md` |
| Configure OKE managed node pools with Generic VNIC Attachment secondary VNIC profiles and Application Resources                                | Start with `oci/oke/gva-node-pools.md`, then load `oci/oke/skills/oke-gva-deployer/SKILL.md` |
| Deploy or validate Multus NetworkAttachmentDefinitions and multi-interface pods on OKE                                                         | Start with `oci/oke/multus-multihome.md`, then load `oci/oke/skills/oke-multihome-deployer/SKILL.md` |
| Deploy an OCI Function from a local macOS or Linux workstation                                                                                 | `oci/functions/oci-functions-deploy/SKILL.md` |
| Troubleshoot OCI Functions setup, deployment, invocation, or observability                                                                     | `oci/functions/oci-functions-troubleshoot/SKILL.md` |
| Generate or update a database-focused Security Zone recipe or Security Zone for a specifically intended follow-on Database Service operation   | `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-security-zone-skill-for-database-operations/SKILL.md` |
| Generate or update Terraform Configuration for OCI Exadata Database Service on Dedicated Infrastructure                                        | `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-exadata-database-skill/SKILL.md` |
| Generate or update OCI IAM Terraform configuration to support a DB operation                                                                   | `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-iam-skill-for-database-operations/SKILL.md` |
| Generate or update DB-scoped OCI networking Terraform for VCNs, subnets, routes, gateways, security lists, NSGs, or ZPR security-attribute assignments; for a non-DB request, use only if no other applicable networking skill is available and the user confirms this limited scope | `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-networking-skill-for-database-operations/SKILL.md` |
| OCI IoT domains, domain groups, digital twin models, adapters, instances, relationships, raw commands, Data API access, or HTTPS publish flows | `oci/iot-platform/SKILL.md` |
| OCI Database Cloud Services request | Identify one of `exadb-xs`, `basedb`, `exadb-d`, or `exacc` under `oci/database-cloud-services/`; if it is not explicit, ask the user to choose. Then read only that service directory's `SKILL.md`. |
| Exadata Cloud@Customer (ExaCC) inspection or inventory, including infrastructure, VM clusters, DB servers, maintenance history, capacity, or versions after ExaCC is selected | `oci/database-cloud-services/exacc/SKILL.md` |
| ExaDB-D / ExaCS after it has been selected as the database service | `oci/database-cloud-services/exadb-d/SKILL.md` |
| OCI Generative AI models, custom/imported models, endpoints, or private endpoints                                                              | `oci/enterprise-ai/SKILL.md` |
| OCI Responses API agents, tools, memory, File Search, Code Interpreter, MCP, or SQL Search                                                     | `oci/enterprise-ai/SKILL.md` |
| OCI Generative AI and OCI Generative AI Agents cost estimation                                                                                 | `oci/enterprise-ai/cost/cost-estimation.md` |
| OCI Enterprise AI governance, IAM, API keys, OAuth, guardrails, or ZPR                                                                         | `oci/enterprise-ai/governance/private-endpoints-and-governance.md` |

## Database Cloud Services Routing

| Topic | Start With |
|-------|------------|
| OCI Database Cloud Services request | Identify one of `exadb-xs`, `basedb`, `exadb-d`, or `exacc` under `oci/database-cloud-services/`; if it is not explicit, ask the user to choose. Then read only that service directory's `SKILL.md`. |
| ExaDB-XS after it has been selected as the database service | `oci/database-cloud-services/exadb-xs/SKILL.md` |
| BaseDB after it has been selected as the database service | `oci/database-cloud-services/basedb/SKILL.md` |
| ExaDB-D / ExaCS after it has been selected as the database service | `oci/database-cloud-services/exadb-d/SKILL.md` |
| ExaCC / Exadata Cloud@Customer after it has been selected as the database service | `oci/database-cloud-services/exacc/SKILL.md` |

## Key Starting Points

- `oci/oke/cluster-design.md`
- `oci/oke/troubleshooting.md`
- `oci/oke/gva-node-pools.md`
- `oci/oke/multus-multihome.md`
- `oci/functions/oci-functions-deploy/SKILL.md`
- `oci/functions/oci-functions-troubleshoot/SKILL.md`
- `oci/functions/oci-functions-deploy/references/oci-functions-quickstart.md`
- `oci/functions/oci-functions-troubleshoot/references/error-patterns.md`
- `oci/database-cloud-services/exadb-xs/SKILL.md`
- `oci/database-cloud-services/basedb/SKILL.md`
- `oci/database-cloud-services/exacc/SKILL.md`
- `oci/database-cloud-services/exacc/references/oci-api-mcp-server.md`
- `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-security-zone-skill-for-database-operations/SKILL.md`
- `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-exadata-database-skill/SKILL.md`
- `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-iam-skill-for-database-operations/SKILL.md`
- `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-networking-skill-for-database-operations/SKILL.md`
- `oci/iot-platform/SKILL.md`
- `oci/iot-platform/references/cli-workflows.md`
- `oci/iot-platform/references/mcp-optional-use.md`
- `oci/database-cloud-services/exadb-d/SKILL.md`
- `oci/enterprise-ai/SKILL.md`
- `oci/enterprise-ai/models/enterprise-ai-models.md`
- `oci/enterprise-ai/agent-workflows/responses-api-agents.md`
- `oci/enterprise-ai/cost/cost-estimation.md`
- `oci/enterprise-ai/governance/private-endpoints-and-governance.md`

## Operational Tools

The OKE operational skills include deterministic helper tools under `oci/oke/scripts/` and skill-specific helper scripts under `oci/oke/skills/*/scripts/`.

- Read-only discovery and evidence tools may be used to collect context.
- Generate-only tools may produce manifests, commands, Terraform snippets, or reports.
- Any tool or command that creates, updates, deletes, patches, restarts, scales, drains, debugs, assigns IPs, applies manifests, or otherwise mutates OCI or Kubernetes resources requires explicit user approval first.
- `oci/oke/scripts/gva-menu.sh` is allowed to create an OKE node pool for the GVA workflow only after the user approves execution and completes its final `CREATE` confirmation.
- `oci/oke/scripts/node-doctor-run.sh` requires approval before execution because it creates a temporary debug pod and may delete that pod during cleanup.

## Common Multi-Step Flows

| Task                                                             | Recommended Sequence |
|------------------------------------------------------------------|----------------------|
| Plan a production OKE cluster                                    | `oke/cluster-design.md` |
| Diagnose an OKE service with no load balancer IP                 | `oke/troubleshooting.md` |
| Build a node pool with workload-specific secondary VNIC profiles | `oke/gva-node-pools.md` -> `oke/multus-multihome.md` if pods need multiple interfaces |
| Validate Multus pod networking on GVA-enabled nodes              | `oke/multus-multihome.md` -> `oke/troubleshooting.md` if symptoms remain |
| Investigate OKE workload access to OCI APIs                      | `oke/troubleshooting.md` |
| Deploy a local function                                          | `functions/oci-functions-deploy/SKILL.md` -> preflight -> Fn context validation -> OCIR auth check -> app selection -> scaffold -> deploy |
| Troubleshoot a failed function deploy                            | `functions/oci-functions-troubleshoot/SKILL.md` -> `functions/oci-functions-troubleshoot/references/error-patterns.md` -> `functions/oci-functions-troubleshoot/references/deploy.md` |
| Troubleshoot function invocation failures                        | `functions/oci-functions-troubleshoot/SKILL.md` -> `functions/oci-functions-troubleshoot/references/invoke.md` -> logs, traces, metrics, and limits |
| Generate OCI Security Zone Terraform configuration               | `database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-security-zone-skill-for-database-operations/SKILL.md` -> confirm the intended follow-on DB operation and target compartment -> explain compartment-wide effects and the mandatory CIS baseline -> proceed after required user acknowledgements -> validate and generate without running Terraform |
| Generate OCI Exadata Database Service Terraform configuration    | `database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-exadata-database-skill/SKILL.md` -> validate requested-object inputs read-only -> generate configuration without running Terraform |
| Generate OCI IAM Terraform configuration for DB operations       | `database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-iam-skill-for-database-operations/SKILL.md` -> establish DB intent or ask before collecting inputs or querying OCI -> determine supported module -> validate and generate without running Terraform |
| Generate OCI networking Terraform configuration                  | Use directly when the request or established context concerns DB provisioning/operations, or the user supplies a DB use case -> otherwise prefer another applicable networking skill; if none is available, explain this skill's limited DB scope and wait for affirmative confirmation before inspecting the target, collecting inputs, validating OCI resources, or generating configuration -> load `database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-networking-skill-for-database-operations/SKILL.md` -> check supported scope -> collect and validate inputs -> generate a compatible configuration change without running Terraform |
| Explore or update OCI IoT digital twin resources                 | `iot-platform/SKILL.md` -> `iot-platform/references/cli-workflows.md` -> `iot-platform/references/resilience-guidance.md` |
| Publish test telemetry to an OCI IoT twin                        | `iot-platform/SKILL.md` -> `iot-platform/references/cli-workflows.md` -> `iot-platform/templates/publish-curl.template.sh` |
| Create, list, or manage an OCI database service resource          | Identify the database service -> read only `database-cloud-services/<selected-service>/SKILL.md` -> follow that service's workflow |
| Inspect or inventory ExaCC resources                               | Select ExaCC -> `database-cloud-services/exacc/SKILL.md` -> `references/oci-api-mcp-server.md` -> run exact scoped allowlisted reads through the OCI API MCP server |
| Build a governed enterprise assistant                            | `enterprise-ai/SKILL.md` -> `enterprise-ai/agent-workflows/agent-tools.md` -> `enterprise-ai/data/rag-and-search.md` -> `enterprise-ai/governance/private-endpoints-and-governance.md` |

## Scope Boundaries

- Keep OCI service, networking, IAM, agent hosting, and cost-estimation guidance in this domain.
- Route Security Zone Terraform configuration to `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-security-zone-skill-for-database-operations/` only for a specifically intended follow-on Database Service operation. It is generate-only, applies to the target compartment and subcompartments, and its minimum CIS Level 1 baseline includes a non-Database policy; it does not deploy or manage other Cloud Guard, IAM, or network resources.
- Route Exadata Database Service Terraform configuration to `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-exadata-database-skill/`; it supports only Cloud Exadata Infrastructure, Cloud VM Clusters, DB Homes, Container Databases, and Pluggable Databases, and does not create IAM or network prerequisites.
- Route OCI IAM Terraform configuration for DB operations to `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-iam-skill-for-database-operations/`. Establish DB intent before collecting inputs, querying OCI, or generating configuration. It supports only the skill's allowlisted upstream compartments, groups, dynamic groups, policies, and Identity Domains capabilities; eligible group configurations can manage existing-user memberships, but standalone user-account administration and unrelated IAM work are out of scope.
- Route database-supporting OCI networking Terraform to `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/terraform-oci-landing-zone-module-networking-skill-for-database-operations/`. Use it directly when the request or established context concerns DB provisioning or operations, or the user explicitly gives a DB use case. Without DB context, prefer another applicable networking skill; use this DB-team subset only when no other applicable skill is available and the user confirms its limited scope. Get that confirmation before inspecting the target, collecting inputs, validating OCI resources, or generating configuration. DB context or confirmation does not expand the allowlist in the nested skill's `references/module-support.md`; the skill supports only its published subset of `oci-landing-zones/terraform-oci-modules-networking`, supports ZPR security-attribute assignments only for new VCNs (not existing-VCN injection), and does not manage ZPR policies.
- A request to generate networking Terraform that supports a database is not itself a request to create or manage an OCI Database Cloud Service resource. Route it to the networking skill above without requiring selection of `exadb-xs`, `basedb`, `exadb-d`, or `exacc`; use the database-service selection flow only for database-service resource requests.
- Route OCI IoT domain, digital twin, adapter, device publish, raw command, and Data API workflows to `oci/iot-platform/`.
- Route OCI Database Cloud Services workflows through one of `oci/database-cloud-services/exadb-xs/`, `basedb/`, `exadb-d/`, or `exacc/`; select a service before reading any service-specific files, then keep reads scoped to that service directory. `oci/database-cloud-services/oci-landing-zone-terraform-module-for-database-operations/` contains Terraform skills and is not a database service.
- Route ExaCC inspection and inventory to `oci/database-cloud-services/exacc/`; it is read-only and scoped to Exadata Cloud@Customer command families through the OCI API MCP server. Keep ExaDB-D/ExaCS Dedicated Infrastructure and ExaDB-XS requests in their own service skills.
- Route Oracle Database-owned implementation details to `db/features/`.
- Route APEX artifact generation to `apex/apexlang-router/`.
- Prefer official Oracle documentation for OCI service limits, IAM verbs, endpoint formats, regions, and pricing inputs because these change frequently.

## Sources

- https://docs.oracle.com/en-us/iaas/Content/ContEng/home.htm
- https://docs.oracle.com/en-us/iaas/Content/ContEng/Tasks/contengAttaching_Multiple_VNICs.htm
- https://docs.oracle.com/en-us/iaas/Content/ContEng/Tasks/contenggrantingworkloadaccesstoresources.htm
- https://github.com/oracle-terraform-modules/terraform-oci-oke
- https://github.com/oci-landing-zones/terraform-oci-modules-oracle-database/tree/main/exadata-database
- https://github.com/oci-landing-zones/terraform-oci-modules-iam
- https://github.com/oci-landing-zones/terraform-oci-modules-networking
- https://registry.terraform.io/providers/oracle/oci/latest/docs
- https://docs.oracle.com/en/engineered-systems/exadata-cloud-service/ecscm/exadata-cloud-infrastructure-overview.html
- https://docs.oracle.com/en-us/iaas/tools/oci-cli/latest/oci_cli_docs/cmdref/db/cloud-vm-cluster.html
- https://docs.oracle.com/en-us/iaas/tools/oci-cli/latest/oci_cli_docs/cmdref/db/cloud-exa-infra.html
- https://docs.oracle.com/en-us/iaas/Content/internet-of-things/home.htm
- https://github.com/oracle-samples/oci-iot-samples
- https://docs.oracle.com/en-us/iaas/Content/generative-ai/overview.htm
- https://docs.oracle.com/en-us/iaas/Content/generative-ai/home.htm
- https://docs.oracle.com/en-us/iaas/Content/Functions/home.htm
- https://docs.oracle.com/en-us/iaas/Content/Functions/Tasks/functionsquickstartlocalhost.htm
- https://docs.oracle.com/en-us/iaas/Content/Functions/Tasks/functionscreatingapps.htm
- https://docs.oracle.com/en-us/iaas/Content/Functions/Tasks/functionstroubleshooting.htm
