# ORDS 26.3 MCP settings

## Built-in tools (26.3.1 and later)

Use `mcp.tool.<name>.enabled`, `mcp.tool.<name>.scope`, and `mcp.tool.<name>.role` for `database_list`, `schema_information`, `sql_run`, `report_list`, `report_sql`, and `report_execute`. Pool settings override global defaults key by key.

- `enabled` defaults to `true`. For example, disable ad hoc SQL for one pool with `ords --config /path/to/conf config --db-pool mcp-hr set mcp.tool.sql_run.enabled false`.
- Use only the access setting for the active authorization mode. A conflicting scope or role setting blocks the tool for that pool. A tool grant adds to the pool grant.
- A caller can discover a built-in tool when at least one authorized pool permits it. The selected pool still controls whether the caller can use it there.

## Custom SQL and reports

- Store admin-defined SQL tools as JSON files in `<config>/global/mcp_tools/`. Use bind variables for inputs. The caller needs access to both the tool and a database where it can run.
- Store shared report definitions under `<config>/global/mcp_reports/` or pool-specific definitions under `<config>/databases/<pool>/mcp_reports/`. Enable reports stored in `DBTOOLS$MCP_REPORTS` with `feature.mcp.schemaReports=true`. The default is `false`, and a pool value overrides the global setting.

## Database authentication

Choose `db.authentication` per pool. This controls the database connection after ORDS authorizes the MCP request.

| Mode | Database identity |
|---|---|
| `PASSWORD` (default) | The pool's `db.username` and secure `db.password`. |
| `APP_TOKEN` | A database access token for the configured application. |
| `APP_TOKEN_WITH_END_USER_TOKEN` | The application access token plus the authenticated caller's token as the database end-user security context. |

For either application-token mode, configure pool settings `db.access.token.endpoint` (trusted HTTPS), `db.access.client.id`, and `db.access.scope` (space-separated when multiple). Store `db.access.client.secret` with `ords --config /path/to/conf config --db-pool mcp-hr secret db.access.client.secret`. Have the database administrator configure the application identity and, for end-user access, the data roles and grants in a database that supports Deep Data Security. Test with a caller who has the intended grant and another who lacks it.

## Sources

- [ORDS 26.3 MCP tools, database authentication, and auditing](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/orddg/using-ords-model-context-protocol-mcp.html)
- [ORDS 26.3 custom SQL tool definitions](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/orddg/custom-sql-tools.html)
- [ORDS 26.3 configuration settings and directories](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/about-REST-configuration-files.html)
