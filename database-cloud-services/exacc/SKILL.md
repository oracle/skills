---
name: exacc
description: Inspect and inventory Oracle Exadata Cloud@Customer (ExaCC) through the OCI API MCP server. Covers Exadata infrastructure, VM cluster networks, VM clusters and their maintenance history, DB servers, unallocated capacity, and infrastructure and Grid Infrastructure versions.
---

# ExaCC

Use the OCI API MCP server for live ExaCC reads. If the MCP tools are unavailable, point the user to Oracle's setup instructions in Sources. For conceptual questions, use the sources without querying OCI resources.

## Scope

Match the request to an exact command in the [ExaCC read allowlist](references/oci-api-mcp-server.md#allowed-exacc-commands). It includes specific list and get commands, including reads of available VM cluster maintenance updates and update histories.

For a non-read ExaCC request, say "This ExaCC skill supports read operations only" and stop that operation before collecting inputs or calling MCP. For a read outside the allowlist, explain the skill's scope. If the server denies a command, report the denial and stop that operation. Use only the OCI API MCP server for the reads covered by this skill.

Keep the target within Exadata Cloud@Customer. Exadata Database Service on Dedicated Infrastructure (such as `cloud-vm-cluster` and `cloud-exa-infra`) and Exadata Database Service on Exascale Infrastructure (such as `exadb-vm-cluster`) use different command families.

## Resource Scope

Exadata infrastructure is the parent scope for VM cluster networks, VM clusters, and DB servers. A VM cluster can reference a VM cluster network, and its VMs run on DB servers. Scope maintenance update and history reads to the VM cluster. DB homes, databases, and PDBs belong to separate Database Service workflows.

## Workflow

1. Identify the target resource and operation and apply the scope rules.
2. Use the [OCI API MCP reference](references/oci-api-mcp-server.md) to choose the exact command, check its help, and resolve the required scope. For an inspection of a single resource, use its allowed get command when the OCID is known. Resolve a display name with a scoped list first.
3. Run the confirmed read through `run_oci_command`. For inventory, follow the reference's pagination guidance and report the scope, results, and any incomplete portions.

## Sources

- [Oracle OCI API MCP server setup and tools](https://github.com/oracle/mcp/tree/main/src/oci-api-mcp-server)
- [Oracle Exadata Cloud@Customer architecture overview](https://docs.oracle.com/en/engineered-systems/exadata-cloud-at-customer/eccid/exacc_overview.html)
- [Oracle Exadata Cloud@Customer VM cluster and network management](https://docs.oracle.com/en-us/iaas/exadata/doc/ecc-manage-vm-clusters.html)
