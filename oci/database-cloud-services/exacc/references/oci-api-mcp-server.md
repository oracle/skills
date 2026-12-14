# ExaCC OCI API MCP Reference

## Allowed ExaCC Commands

Use only the exact subcommands listed for each family. The allowlist applies to this skill. The connected MCP server enforces its own denylist.

| Command family | Allowed subcommands |
| --- | --- |
| `db exadata-infrastructure` | `list`, `get` |
| `db vm-cluster-network` | `list`, `get` |
| `db vm-cluster` | `list`, `get`, `list-updates`, `get-update`, `list-update-histories`, `get-update-history` |
| `db db-server` | `list`, `get` |
| `db exadata-infrastructure-un-allocated-resources` | `get` |
| `db infrastructure-target-version` | `get` |
| `db gi-version` | `list` |

## Command Help and Scope

- Call `get_oci_command_help` with the exact command name and no flags, for example `db vm-cluster-network get`. Use the returned help for required flags, filters, and pagination, then pass the full command to `run_oci_command`. Both tools take a `command` string without the leading `oci`.
- Use the connected server's authentication and connection settings. Omit overrides such as `--auth`, `--profile`, `--config-file`, `--endpoint`, and `--proxy`. Keep credentials out of commands and summaries.
- Use the compartment, region, and parent scope provided or established by permitted reads. Ask for missing scope. For a network or DB server get, supply both the child OCID and the Exadata infrastructure OCID. For a compartment-wide VM cluster list, the infrastructure filter is optional. Add it for inventory under a particular infrastructure.
- To inspect a resource by display name, list within the known scope. Use a display name filter when supported and check all result pages before deciding whether the name uniquely matches. If multiple resources match, show their OCIDs and ask the user to choose. If none match, report the scope searched.
- For infrastructure target versions, set `--target-resource-type EXACC_INFRASTRUCTURE` and supply the ExaCC infrastructure OCID. For Grid Infrastructure versions specific to ExaCC, use a documented resource or shape filter for the user's target. Ask for the target if the scope is missing.

## Example MCP Command Strings

Use actual scoped values in place of the placeholders. Confirm the flags with live command help before executing.

```text
db exadata-infrastructure list --compartment-id <compartment-ocid>
db exadata-infrastructure get --exadata-infrastructure-id <infrastructure-ocid>
db vm-cluster-network list --compartment-id <compartment-ocid> --exadata-infrastructure-id <infrastructure-ocid>
db vm-cluster-network get --exadata-infrastructure-id <infrastructure-ocid> --vm-cluster-network-id <network-ocid>
db vm-cluster list --compartment-id <compartment-ocid>
db vm-cluster get --vm-cluster-id <vm-cluster-ocid>
db vm-cluster list-updates --vm-cluster-id <vm-cluster-ocid>
db vm-cluster get-update --vm-cluster-id <vm-cluster-ocid> --update-id <update-ocid>
db vm-cluster list-update-histories --vm-cluster-id <vm-cluster-ocid>
db vm-cluster get-update-history --vm-cluster-id <vm-cluster-ocid> --update-history-entry-id <history-entry-ocid>
db db-server list --compartment-id <compartment-ocid> --exadata-infrastructure-id <infrastructure-ocid>
db db-server get --exadata-infrastructure-id <infrastructure-ocid> --db-server-id <db-server-ocid>
db exadata-infrastructure-un-allocated-resources get --exadata-infrastructure-id <infrastructure-ocid>
db infrastructure-target-version get --compartment-id <compartment-ocid> --target-resource-id <infrastructure-ocid> --target-resource-type EXACC_INFRASTRUCTURE
```

## Pagination

For a complete list, use `--all` when supported. Otherwise, pass the returned `opc-next-page` token as `--page` when supported and continue until the server returns no next-page token. Report partial results if a page fails.

## Error Handling

- **Denied command.** Report the server denial and stop that operation.
- **Unexpected argument or missing parameter.** Check the exact command's help. Retry once if the correct arguments and scope are known.
- **Authentication or authorization error.** Report the returned error and ask the user to check the server's authentication or IAM access as appropriate. For a combined not-authorized-or-not-found error, also ask the user to verify the resource and region.
- **Resource not found or service unavailable.** Report the failing scope. Ask for corrected scope when needed and continue only with other scopes requested by the user.

## Sources

- [Oracle OCI API MCP server](https://github.com/oracle/mcp/tree/main/src/oci-api-mcp-server) and [upstream denylist](https://github.com/oracle/mcp/blob/main/src/oci-api-mcp-server/oracle/oci_api_mcp_server/denylist)
- [OCI CLI Database command reference](https://docs.oracle.com/en-us/iaas/tools/oci-cli/latest/oci_cli_docs/cmdref/db.html)
- [Infrastructure target version command](https://docs.oracle.com/en-us/iaas/tools/oci-cli/latest/oci_cli_docs/cmdref/db/infrastructure-target-version/get.html) and [Grid Infrastructure version command](https://docs.oracle.com/en-us/iaas/tools/oci-cli/latest/oci_cli_docs/cmdref/db/gi-version/list.html)
