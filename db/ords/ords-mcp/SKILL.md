---
name: ords-mcp
description: Set up, connect to, or troubleshoot the Oracle REST Data Services (ORDS) MCP server. Use for the /mcp endpoint, OAuth JWT setup, scope or role access, dedicated database pools, and MCP tool discovery.
---

# ORDS MCP

Use ORDS 26.2 or later in standalone mode. Point a Streamable HTTP MCP client at the HTTPS URL `https://<ords-host>/mcp`. The endpoint lives at the host root, outside the `/ords` REST path.

## Set up the server

Confirm the ORDS version, active configuration directory, public HTTPS URL, identity provider, and target database service. Start with one pool and a database account with only the required grants. `sql_run` can execute SQL and PL/SQL with that account's privileges.

Set the JWT issuer to the token's `iss`, the audience to the intended `aud`, and the JWK URL to the identity provider's signing-key endpoint. Enable MCP in the same global configuration.

```sh
ords --config /path/to/conf config set --global mcp.security.jwt.profile.issuer https://idp.example.com
ords --config /path/to/conf config set --global mcp.security.jwt.profile.audience https://ords.example.com/mcp
ords --config /path/to/conf config set --global mcp.security.jwt.profile.jwk.url https://idp.example.com/.well-known/jwks.json
ords --config /path/to/conf config set --global feature.mcp true
```

For OAuth discovery, set the optional global `mcp.security.jwt.profile.authorization.server.url` to the authorization server URL. Without it, configure the OAuth server in the client or supply a JWT access token through the client's secret configuration.

Create a separate direct database pool. Setting `mcp.scope` or `mcp.role` reserves the pool for MCP and removes it from REST URL mapping. In password mode, all callers authorized for the pool share its database identity.

```sh
ords --config /path/to/conf config --db-pool mcp-hr set db.connectionType basic
ords --config /path/to/conf config --db-pool mcp-hr set db.hostname db.example.com
ords --config /path/to/conf config --db-pool mcp-hr set db.port 1521
ords --config /path/to/conf config --db-pool mcp-hr set db.servicename hrpdb
ords --config /path/to/conf config --db-pool mcp-hr set db.username HR_MCP_READER
ords --config /path/to/conf config --db-pool mcp-hr secret db.password
```

Choose one authorization mode for the ORDS instance. Use the same CLI pattern with `config set --global` for the JWT role claim and `config --db-pool mcp-hr set` for the pool access setting.

| Mode | Global JWT setting | Pool setting | JWT access token must carry |
|---|---|---|---|
| Scope (default) | Leave `mcp.security.jwt.profile.role.claim.name` unset | `mcp.scope`, for example `urn:example:ords:mcp:hr` | `urn:oracle:dbtools:ords:mcpserver:all` and the pool scope. If both values are the same, one scope covers both. |
| Role | Set `mcp.security.jwt.profile.role.claim.name` to the JSON Pointer for the roles claim, for example `/roles` | `mcp.role`, for example `ORDS_MCP_HR` | On 26.2, the global MCP scope and the pool role. On 26.3, the `ORDS_MCP_SERVER` role and the pool role. |

Set optional pool `db.description` to label the target in detailed `database_list` results. Start or restart ORDS with the selected configuration.

## Connect and verify

1. Run `curl -i https://ords.example.com/mcp` without a token. Expect `401` with a Bearer challenge. Check the metadata URL from the challenge, typically `/.well-known/oauth-protected-resource/mcp` on the same host.
2. Set the client server URL to `https://ords.example.com/mcp`, select Streamable HTTP, and authenticate with OAuth or an `Authorization: Bearer <access-token>` header via the client's secret configuration.
3. Use the client to initialize and run `tools/list`. Call `database_list` and confirm it returns the intended pool. If authorized, verify database access with `schema_information` or `SELECT 1 FROM dual` through `sql_run`.

| Symptom | Check |
|---|---|
| Endpoint missing | Standalone deployment, root `/mcp` route, `feature.mcp`, complete global JWT profile, and the same config directory at startup. |
| `401` with a token | Token expiry, subject, issuer, audience, and whether ORDS can reach the configured JWKS URL. |
| `403` with `insufficient_scope` | The token's server grant for the active mode and ORDS version. |
| Pool or tool missing | Pool connectivity and credentials, matching pool scope or role, and any tool-specific policy. |
| Client handshake fails | Use Streamable HTTP. For direct JSON-RPC requests use POST, `Content-Type: application/json`, and `Accept: application/json, text/event-stream`. ORDS supports MCP protocol versions `2025-06-18` and `2025-11-25`. |

## Oracle Version Notes (19c vs 26ai)

Basic MCP setup depends on the ORDS release. For ORDS 26.3 tool policies, custom SQL, reports, or Oracle AI Database Deep Data Security, use [the 26.3 settings reference](references/ords-26.3-settings.md).

## Sources

- [ORDS 26.2 installation and configuration guide](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.2/ordig/configuring-model-context-protocol-mcp.html)
- [ORDS 26.2 developer guide and direct pool setup](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.2/orddg/using-ords-model-context-protocol-mcp.html)
- [ORDS 26.3 installation and configuration guide](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.3/ordig/configuring-model-context-protocol-mcp.html)
