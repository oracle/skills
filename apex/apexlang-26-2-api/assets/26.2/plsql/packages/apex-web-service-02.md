# APEX_WEB_SERVICE routines, part 2

[API index](./apex-web-service.md) · Source `core/wwv_flow_webservices_api.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_WEB_SERVICE](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_WEB_SERVICE.html).

### `oauth_authenticate (procedure)`

```plsql
procedure oauth_authenticate(
    p_token_url         in varchar2,
    p_client_id         in varchar2,
    p_client_secret     in varchar2,
    p_flow_type         in varchar2 default OAUTH_CLIENT_CRED,
    p_proxy_override    in varchar2 default null,
    p_transfer_timeout  in number   default 180,
    p_wallet_path       in varchar2 default null,
    p_wallet_pwd        in varchar2 default null,
    p_https_host        in varchar2 default null,
    p_scope             in varchar2 default null);
```

**Parameters**

- `p_token_url`: The URL endpoint of the OAuth token service.
- `p_client_id`: OAuth Client ID to use for authentication.
- `p_client_secret`: OAuth Client Secret to use for authentication.
- `p_flow_type`: OAuth flow type. Only OAUTH_CLIENT_CRED is supported at this time.
- `p_proxy_override`: The proxy to use for the request.
- `p_transfer_timeout`: The amount of time in seconds to wait for a response.
- `p_wallet_path`: The filesystem path to a wallet if request is https. For example, 'file:/usr/home/oracle/WALLETS'.
- `p_wallet_pwd`: The password to access the wallet.
- `p_https_host`: The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request.
- `p_scope`: The OAuth scope to identify groups of attributes that will be requested from the OAuth provider. Separate multiple scopes with blanks. For example, `profile email`.

**Example**

```plsql
begin
apex_web_service.oauth_authenticate(
p_token_url     => '[URL to ORDS OAuth token service: http(s)://{host}:{port}/ords/.../oauth/token]',
p_client_id     => '[client-id]',
p_client_secret => '[client-secret]');
end;
```

### `oauth_authenticate (procedure), deprecated`

```plsql
procedure oauth_authenticate(
    p_token_url            in varchar2,
    p_credential_static_id in varchar2,
    p_proxy_override       in varchar2 default null,
    p_transfer_timeout     in number   default 180,
    p_wallet_path          in varchar2,
    p_wallet_pwd           in varchar2,
    p_https_host           in varchar2 default null,
    p_scope                in varchar2 default null );
```

`OAUTH_AUTHENTICATE Procedure Signature 2` has been deprecated, because `p_wallet_path` and `p_wallet_pwd` do not have a default value. Oracle recommends using `OAUTH_AUTHENTICATE_CREDENTIAL` instead.

**Parameters**

- `p_token_url`: The URL endpoint of the OAuth token service.
- `p_credential_static_id`: The name of the Web Credentials to be used. Web Credentials are configured in Workspace Utilities.
- `p_proxy_override`: The proxy to use for the request.
- `p_transfer_timeout`: The amount of time in seconds to wait for a response.
- `p_wallet_path`: The filesystem path to a wallet if request is HTTPS. For example, file:/usr/home/oracle/WALLETS
- `p_wallet_pwd`: The password to access the wallet.
- `p_https_host`: The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request.
- `p_scope`: The OAuth scope to be used for this request. APEX will use or request an access token with the specified scope. Separate multiple scopes with blanks.

**Example**

```plsql
begin
apex_web_service.oauth_authenticate (
p_token_url              => 'http://{host}:{port}/ords/scott/oauth/token',
p_credential_static_id   => 'My_credentials',
p_wallet_path            => null,
p_wallet_pwd             => null );
end;
```

### `oauth_authenticate_credential (procedure)`

```plsql
procedure oauth_authenticate_credential(
    p_token_url            in varchar2,
    p_credential_static_id in varchar2,
    p_proxy_override       in varchar2 default null,
    p_transfer_timeout     in number   default 180,
    p_wallet_path          in varchar2 default null,
    p_wallet_pwd           in varchar2 default null,
    p_https_host           in varchar2 default null,
    p_scope                in varchar2 default null );
```

This procedure performs OAUTH authentication using a credential store. The obtained access token and its expiry date are stored in a package global.

**Parameters**

- `p_token_url`: The URL endpoint of the OAuth token service.
- `p_credential_static_id`: The name of the Web Credentials to be used. Web Credentials are configured in Workspace Utilities.
- `p_proxy_override`: The proxy to use for the request.
- `p_transfer_timeout`: The amount of time in seconds to wait for a response.
- `p_wallet_path`: The filesystem path to a wallet if request is https. For example, 'file:/usr/home/oracle/WALLETS'
- `p_wallet_pwd`: The password to access the wallet.
- `p_https_host`: The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request.
- `p_scope`: The OAuth scope to be used for this request. APEX will use or request an access token with the specified scope. Separate multiple scopes with blanks.

**Example**

```plsql
begin
apex_web_service.oauth_authenticate_credential(
p_token_url => '[URL to ORDS OAuth token service: http(s)://{host}:{port}/ords/.../oauth/token]',
p_credential_static_id => '[web-credential]');
end;
```

### `oauth_get_last_token (function)`

```plsql
function oauth_get_last_token
return varchar2;
```

This function returns the OAuth access token received in the last `OAUTH_AUTHENTICATE` call.

**Returns:** The OAuth access token from the last OAUTH_AUTHENTICATE call; `NULL` when the token is expired or `OAUTH_AUTHENTICATE` has not been called.

**Example**

```plsql
declare
l_token varchar2(255);
begin
l_token := apex_web_service.oauth_get_last_token;
end;
```

### `oauth_set_token (procedure)`

```plsql
procedure oauth_set_token(
    p_token          in varchar2,
    p_expires        in date      default null );
```

This procedure sets the OAuth Access token to be used in `MAKE_REST_REQUEST` calls within this *database* session. This procedure can be used to set a token which has been obtained by other means than with `OAUTH_AUTHENTICATE` (for instance, custom code).

**Parameters**

- `p_token`: The OAuth access token to be used by `MAKE_REST_REQUEST` calls.
- `p_expires`: (Optional) The token expiry date. If `NULL`, no expiration date is set.

**Example**

```plsql
begin
apex_web_service.oauth_set_token(
p_token => '37948987dqshjgd97638..' );
end;
```

### `parse_response (function)`

```plsql
function parse_response (
    p_collection_name   in varchar2,
    p_xpath             in varchar2,
    p_ns                in varchar2 default null )
    return varchar2;
```

This function parses the response from a Web service that is stored in a collection and returns the result as a `VARCHAR2` type.

**Parameters**

- `p_collection_name`: The name of the collection where the Web service response is stored.
- `p_xpath`: The XPath expression to the desired node.
- `p_ns`: The namespace to the desired node.

**Returns:** The `VARCHAR2` value of the XML node specified by the P_XPATH argument.

**Example**

```plsql
declare
l_response_msg  varchar2(4000);
begin
l_response_msg := apex_web_service.parse_response(
p_collection_name=>'STELLENT_CHECKIN',
p_xpath =>
'//idc:CheckInUniversalResponse/idc:CheckInUniversalResult/idc:StatusInfo/idc:statusMessage/text()',
p_ns=>'xmlns:idc="http://www.stellent.com/CheckIn/"');
end;
```

### `parse_response_clob (function)`

```plsql
function parse_response_clob (
    p_collection_name   in varchar2,
    p_xpath             in varchar2,
    p_ns                in varchar2 default null )
    return clob;
```

This function parses the response from a Web service that is stored in a collection and returns the result as a `CLOB` type.

**Parameters**

- `p_collection_name`: The name of the collection where the Web service response is stored.
- `p_xpath`: The XPath expression to the desired node.
- `p_ns`: The namespace to the desired node.

**Returns:** The `CLOB` value of the XML node specified by the P_XPATH argument.

**Example**

```plsql
DECLARE
l_response_msg  CLOB;
BEGIN
l_response_msg := apex_web_service.parse_response_clob(
p_collection_name=>'STELLENT_CHECKIN',
p_xpath=>
'//idc:CheckInUniversalResponse/idc:CheckInUniversalResult/idc:StatusInfo/idc:statusMessage/text()',
p_ns=>'xmlns:idc="http://www.stellent.com/CheckIn/"');
END;
```

### `parse_xml (function)`

```plsql
function parse_xml (
    p_xml               in sys.xmltype,
    p_xpath             in varchar2,
    p_ns                in varchar2 default null )
    return varchar2;
```

This function parses the response from a Web service returned as an XMLTYPE and returns the value requested as a VARCHAR2.

**Parameters**

- `p_xml`: The XML document as an XMLTYPE to parse.
- `p_xpath`: The XPath expression to the desired node.
- `p_ns`: The namespace to the desired node.

**Returns:** The VARCHAR2 value of the XML node specified by the P_XPATH argument.

### `parse_xml_clob (function)`

```plsql
function parse_xml_clob (
    p_xml               in sys.xmltype,
    p_xpath             in varchar2,
    p_ns                in varchar2 default null )
    return clob;
```

This function parses the response from a Web service returned as an XMLTYPE and returns the value requested as a CLOB.

**Parameters**

- `p_xml`: The xmldocument as an sys.xmltype to parse.
- `p_xpath`: The xPath to the desired node.
- `p_ns`: The namespace to the desired node.

**Returns:** The CLOB value of the XML node specified by the P_XPATH argument.

### `remove_request_header (procedure)`

```plsql
procedure remove_request_header (
    p_name in varchar2 );
```

This procedure removes an HTTP request header (`g_request_headers`). If the header parameter name does not exist, no error is raised. Note: This procedure may reorder the header entries in `g_request_headers`!

**Parameters**

- `p_name`: The name of the header to remove.

**Example**

```plsql
begin
apex_web_service.remove_request_header(
p_name => 'Metadata-Context');
end;
```

### `set_request_ecid_context (procedure)`

```plsql
procedure set_request_ecid_context (
    p_ecid in varchar2 default AUTO_ECID);
```

This procedure adds an Execution Context ID (ECID) HTTP request header to `g_request_headers`. This will override the application level security setting "Pass ECID".

**Parameters**

- `p_ecid`: The identifier for the execution context. - If set to NULL, no ECID header will be added. - If set to `AUTO_ECID` (the default), an automatically determined ECID header will be added. - If set to something else,…

**Example**

```plsql
begin
apex_web_service.set_request_ecid_context;
end;
```

### `set_request_headers (procedure)`

```plsql
procedure set_request_headers (
    p_name_01            in varchar2,
    p_value_01           in varchar2,
    p_name_02            in varchar2 default null,
    p_value_02           in varchar2 default null,
    p_name_03            in varchar2 default null,
    p_value_03           in varchar2 default null,
    p_name_04            in varchar2 default null,
    p_value_04           in varchar2 default null,
    p_name_05            in varchar2 default null,
    p_value_05           in varchar2 default null,
    p_reset              in boolean  default true,
    p_skip_if_exists     in boolean  default false );
```

This procedure sets HTTP request headers (`g_request_headers`) for subsequent `MAKE_REQUEST` or `MAKE_REST_REQUEST` calls.

**Parameters**

- `p_name_01`: Name of the 1st header to set.
- `p_value_01`: Value of the 1st header to set.
- `p_name_02`: Name of the 2nd header to set.
- `p_value_02`: Value of the 2nd header to set.
- `p_name_03`: Name of the 3rd header to set.
- `p_value_03`: Value of the 3rd header to set.
- `p_name_04`: Name of the 4th header to set.
- `p_value_04`: Value of the 4th header to set.
- `p_name_05`: Name of the 5th header to set.
- `p_value_05`: Value of the 5th header to set.
- `p_reset`: Whether to clear the request header array before.
- `p_skip_if_exists`: If TRUE, any existing headers with the same name remain unchanged. For example, if you pass in "Content-Type" as `p_name_NN` and that header is already present in the `apex_web_services.g_request_headers` array, then…

**Example**

```plsql
begin
apex_web_service.set_request_headers(
p_name_01        => 'Content-Type',
p_value_01       => 'application/json',
p_name_02        => 'User-Agent',
p_value_02       => 'APEX',
p_reset          => false,
p_skip_if_exists => true );
end;
```
