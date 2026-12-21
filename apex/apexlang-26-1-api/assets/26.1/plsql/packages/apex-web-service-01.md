# APEX_WEB_SERVICE routines, part 1

[API index](./apex-web-service.md) · Source `core/wwv_flow_webservices_api.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_WEB_SERVICE](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_WEB_SERVICE.html).

### `append_to_multipart (procedure)`

```plsql
procedure append_to_multipart (
    p_multipart     in out nocopy t_multipart_parts,
    p_name          in            varchar2,
    p_filename      in            varchar2 default null,
    p_content_type  in            varchar2 default 'application/octet-stream',
    p_body_blob     in            blob );
```

**Parameters**

- `p_multipart`: The table type for the multipart/request body, `t_multipart_parts`.
- `p_name`: The name of the multipart data.
- `p_filename`: The filename of the multipart data if it exists.
- `p_content_type`: The content type of the multipart data. The default value is 'application/octet-stream'.
- `p_body_blob`: The content to add in BLOB.

**Example**

```plsql
declare
l_multipart    apex_web_service.t_multipart_parts;
begin
apex_web_service.append_to_multipart (
p_multipart    => l_multipart,
p_name         => 'param1',
p_filename     => 'filename1',
p_content_type => 'application/octet-stream',
p_body_blob    => (select blob from table where id = 1) );
end;
```

### `append_to_multipart (procedure)`

```plsql
procedure append_to_multipart (
    p_multipart     in out nocopy t_multipart_parts,
    p_name          in            varchar2,
    p_filename      in            varchar2 default null,
    p_content_type  in            varchar2 default null,
    p_body          in            clob );
```

**Parameters**

- `p_multipart`: The table type for the multipart/request body, `t_multipart_parts`.
- `p_name`: The name of the multipart data.
- `p_filename`: The filename of the multipart data if it exists.
- `p_content_type`: The content type of the multipart data.
- `p_body`: The content to add in CLOB.

**Example**

```plsql
declare
l_multipart    apex_web_service.t_multipart_parts;
begin
apex_web_service.append_to_multipart (
p_multipart    => l_multipart,
p_name         => 'param1',
p_content_type => 'application/json',
p_body         =>  to_clob( '{"hello":"world"}' ) );
end;
```

### `blob2clobbase64 (function)`

```plsql
function blob2clobbase64 (
    p_blob     in blob,
    p_newlines in varchar2 default 'Y',
    p_padding  in varchar2 default 'N' )
    return clob;
```

This function converts a `BLOB` datatype into a `CLOB` that is `base64`-encoded. This is often used when sending a binary as an input to a Web service.

**Parameters**

- `p_blob`: The `BLOB` to convert into a `base64`-encoded `CLOB`.
- `p_newlines`: Whether the generated base64 content will contain line breaks.The default values is 'Y',
- `p_padding`: Whether to pad the generated base64 with "=" so that the length becomes a multiple of 4. The default value is 'N'.

**Returns:** The `base64`-encoded representation of the input `BLOB`.

**Example**

```plsql
declare
l_base64 clob;
l_blob   blob;
begin
l_blob   := my_function_returning_a_blob;
l_base64 := apex_web_service.blob2clobbase64( l_blob );
end;
```

### `clear_request_cookies (procedure)`

```plsql
procedure clear_request_cookies;
```

This procedure clears the cookie globals in `APEX_WEB_SERVICE` and in `UTL_HTTP`, so that the next `MAKE_REST_REQUEST` call executes without sending any cookies.

**Example**

```plsql
begin
apex_web_service.clear_request_cookies;
end;
```

### `clear_request_headers (procedure)`

```plsql
procedure clear_request_headers;
```

This procedure clears the current request headers.

**Example**

```plsql
begin
apex_web_service.clear_request_headers;
end;
```

### `clear_response_headers (procedure)`

```plsql
procedure clear_response_headers;
```

This procedure clears response headers and globals.

**Example**

```plsql
begin
apex_web_service.clear_response_headers;
end;
```

### `clobbase642blob (function)`

```plsql
function clobbase642blob (
    p_clob in clob )
    return blob;
```

This function converts a `CLOB` datatype that is `base64`-encoded into a `BLOB`. This is often used when receiving output from a Web service that contains a binary parameter.

**Parameters**

- `p_clob`: The `base64`-encoded `CLOB` to convert into a `BLOB`.

**Returns:** The `BLOB` represented by the `base64`-encoded data.

**Example**

```plsql
declare
l_base64 CLOB;
l_blob   BLOB;
l_xml    XMLTYPE;
begin
l_base64 := apex_web_service.parse_xml_clob(l_xml, ' //runReportReturn/reportBytes/text()');
l_blob   := apex_web_service.clobbase642blob(l_base64);
end;
```

### `generate_request_body (function)`

```plsql
function generate_request_body (
    p_multipart      in t_multipart_parts,
    p_to_charset     in varchar2 default wwv_flow_lang.get_db_charset )
    return blob;
```

This function generates the multipart/form-data request body from the data in the `t_multiparts` array.

**Parameters**

- `p_multipart`: The table type for the multipart/request body, `t_multipart_parts`.
- `p_to_charset`: The target character set for the parts that are `CLOBs`. This parameter defaults to the current character set of the database.

**Returns:** The request body as a `BLOB`.

**Example**

```plsql
declare
l_multipart    apex_web_service.t_multipart_parts;
l_request_blob blob;
begin
l_request_blob := apex_web_service.generate_request_body (
p_multipart    => l_multipart );
end;
```

### `get_available_requests (function)`

```plsql
function get_available_requests
    return number;
```

Returns available HTTP requests for the current workspace.

**Returns:** Available HTTP request count, before the configured limit is reached.

### `get_request_header (function)`

```plsql
function get_request_header (
    p_header_name varchar2 )
    return varchar2;
```

This function gets a specific request header value out of the request headers array.

### `make_request (function)`

```plsql
function make_request (
    p_url               in varchar2,
    p_action            in varchar2 default null,
    p_version           in varchar2 default '1.1',
    p_envelope          in clob,
    p_username          in varchar2 default null,
    p_password          in varchar2 default null,
    p_scheme            in varchar2 default 'Basic',
    p_proxy_override    in varchar2 default null,
    p_transfer_timeout  in number   default 180,
    p_wallet_path       in varchar2 default null,
    p_wallet_pwd        in varchar2 default null,
    p_https_host        in varchar2 default null)
    return sys.xmltype;
```

! MAKE_REQUEST Function Signature 1

**Parameters**

- `p_url`: The URL endpoint of the Web service.
- `p_action`: The SOAP Action corresponding to the operation invoked.
- `p_version`: The SOAP version (1.1 or 1.2). The default is 1.1.
- `p_envelope`: The SOAP envelope to post to the service.
- `p_username`: The username if basic authentication is required for this service.
- `p_password`: The password if basic authentication is required for this service.
- `p_scheme`: The authentication scheme. Basic (default), AWS, Digest, or `OAUTH_CLIENT_CRED` if supported by your database release.
- `p_proxy_override`: The proxy to use for the request. The proxy supplied overrides the proxy defined in the application attributes.
- `p_transfer_timeout`: The amount of time in seconds to wait for a response.
- `p_wallet_path`: The file system path to a wallet if the URL endpoint is HTTPS. For example, file:/usr/home/oracle/WALLETS The wallet path provided overrides the wallet defined in the instance settings.
- `p_wallet_pwd`: The password to access the wallet.
- `p_https_host`: The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request.

**Returns:** The SOAP service response in an `XMLTYPE`.

### `make_request (procedure)`

```plsql
procedure make_request (
    p_url               in varchar2,
    p_action            in varchar2 default null,
    p_version           in varchar2 default '1.1',
    p_collection_name   in varchar2 default null,
    p_envelope          in clob,
    p_username          in varchar2 default null,
    p_password          in varchar2 default null,
    p_scheme            in varchar2 default 'Basic',
    p_proxy_override    in varchar2 default null,
    p_transfer_timeout  in number   default 180,
    p_wallet_path       in varchar2 default null,
    p_wallet_pwd        in varchar2 default null,
    p_https_host        in varchar2 default null);
```

! MAKE_REQUEST Procedure Signature 1

**Parameters**

- `p_url`: The URL endpoint of the Web service.
- `p_action`: The SOAP Action corresponding to the operation to be invoked.
- `p_version`: The SOAP version (1.1 or 1.2). The default is 1.1.
- `p_collection_name`: The name of the collection to store the response.
- `p_envelope`: The SOAP envelope to post to the service.
- `p_username`: The username if basic authentication is required for this service.
- `p_password`: The password if basic authentication is required for this service.
- `p_scheme`: The authentication scheme. Basic (default), AWS, or Digest if supported by your database release.
- `p_proxy_override`: The proxy to use for the request. The proxy supplied overrides the proxy defined in the application attributes.
- `p_transfer_timeout`: The amount of time in seconds to wait for a response.
- `p_wallet_path`: The file system path to a wallet if the URL endpoint is HTTPS. For example, `file:/usr/home/oracle/WALLETS`. The wallet path provided overrides the wallet defined in the instance settings.
- `p_wallet_pwd`: The password to access the wallet.
- `p_https_host`: The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request.

### `make_request (function)`

```plsql
function make_request (
    p_url                  in varchar2,
    p_action               in varchar2 default null,
    p_version              in varchar2 default '1.1',
    p_envelope             in clob,
    p_credential_static_id in varchar2,
    p_token_url            in varchar2 default null,
    p_proxy_override       in varchar2 default null,
    p_transfer_timeout     in number   default 180,
    p_wallet_path          in varchar2 default null,
    p_wallet_pwd           in varchar2 default null,
    p_https_host           in varchar2 default null,
    p_oauth_scope          in varchar2 default null )
    return sys.xmltype;
```

! MAKE_REQUEST Function Signature 2

**Parameters**

- `p_url`: The URL endpoint of the Web service.
- `p_action`: The SOAP Action corresponding to the operation invoked.
- `p_version`: The SOAP version (1.1 or 1.2). The default is 1.1.
- `p_envelope`: The SOAP envelope to post to the service.
- `p_credential_static_id`: The name of the Web Credentials to be used. Web Credentials are configured in Workspace Utilities.
- `p_oauth_scope`: The OAuth scope to be used for this request. APEX will use or request an access token with the specified scope. Separate multiple scopes with blanks.
- `p_token_url`: The URL to retrieve the token from for token-based authentication flows (such as OAuth2).
- `p_proxy_override`: The proxy to use for the request. The proxy supplied overrides the proxy defined in the application attributes.
- `p_transfer_timeout`: The amount of time in seconds to wait for a response.
- `p_wallet_path`: The filesystem path to a wallet if request is `HTTPS`. For example, file:/usr/home/oracle/WALLETS.
- `p_wallet_pwd`: The password to access the wallet.
- `p_https_host`: The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request.

**Returns:** The SOAP service response as an XMLTYPE.

**Example**

```plsql
declare
l_xml sys.xmltype;
begin
l_xml := apex_web_service.make_request(
p_url                  => 'http://{host}:{port}/path/to/soap/service/',
p_action               => 'doSoapRequest',
p_envelope             => '{SOAP envelope in XML format}',
p_credential_static_id => 'My_Credentials',
p_token_url            => 'http://{host}:{port}/ords/scott/oauth/token' );
end;
```

### `make_request (procedure)`

```plsql
procedure make_request (
    p_url                  in varchar2,
    p_action               in varchar2 default null,
    p_version              in varchar2 default '1.1',
    p_collection_name      in varchar2 default null,
    p_envelope             in clob,
    p_credential_static_id in varchar2,
    p_token_url            in varchar2 default null,
    p_proxy_override       in varchar2 default null,
    p_transfer_timeout     in number   default 180,
    p_wallet_path          in varchar2 default null,
    p_wallet_pwd           in varchar2 default null,
    p_https_host           in varchar2 default null,
    p_oauth_scope          in varchar2 default null );
```

! MAKE_REQUEST Procedure Signature 2

**Parameters**

- `p_url`: The URL endpoint of the Web service.
- `p_action`: The SOAP Action corresponding to the operation invoked.
- `p_version`: The SOAP version (1.1 or 1.2). The default is 1.1.
- `p_collection_name`: The name of the collection to store the response.
- `p_envelope`: The SOAP envelope to post to the service.
- `p_credential_static_id`: The name of the Web Credentials to be used. Web Credentials are configured in Workspace Utilities.
- `p_oauth_scope`: The OAuth scope to be used for this request. APEX will use or request an access token with the specified scope. Separate multiple scopes with blanks.
- `p_token_url`: For token-based authentication flows: The URL where to get the token from.
- `p_proxy_override`: The proxy to use for the request.
- `p_transfer_timeout`: The amount of time in seconds to wait for a response.
- `p_wallet_path`: The filesystem path to a wallet if request is HTTPS. For example, file:/usr/home/oracle/WALLETS
- `p_wallet_pwd`: The password to access the wallet.
- `p_https_host`: The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request

**Example**

```plsql
begin
apex_web_service.make_request(
p_url                  => 'http://{host}:{port}/path/to/soap/service/',
p_collection_name      => 'MY_RESPONSE_COLLECTION',
p_action               => 'doSoapRequest',
p_envelope             => '{SOAP envelope in XML format}',
p_credential_static_id => 'My_Credentials',
p_token_url            => 'http://{host}:{port}/ords/scott/oauth/token' );
end;
```

### `make_rest_request (function)`

```plsql
function make_rest_request(
    p_url                  in varchar2,
    p_http_method          in varchar2,
    p_username             in varchar2                default null,
    p_password             in varchar2                default null,
    p_scheme               in varchar2                default 'Basic',
    p_proxy_override       in varchar2                default null,
    p_transfer_timeout     in number                  default 180,
    p_body                 in clob                    default empty_clob(),
    p_body_blob            in blob                    default empty_blob(),
    p_parm_name            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_parm_value           in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_wallet_path          in varchar2                default null,
    p_wallet_pwd           in varchar2                default null,
    p_https_host           in varchar2                default null,
    p_credential_static_id in varchar2                default null,
    p_token_url            in varchar2                default null,
    p_oauth_scope          in varchar2                default null )
    return clob;
```

Use this function to invoke a RESTful style Web service supplying either name-value pairs, a character-based payload or a binary payload and returning the response in a CLOB.

**Parameters**

- `p_url`: The URL endpoint of the Web service.
- `p_http_method`: The HTTP Method to use (PUT, POST, GET, HEAD or DELETE).
- `p_username`: The username if basic authentication is required for this service.
- `p_password`: The password if basic authentication is required for this service.
- `p_scheme`: The authentication scheme, Basic (default) or AWS or Digest or `OAUTH_CLIENT_CRED` if supported by your database release.
- `p_proxy_override`: The proxy to use for the request. The proxy supplied overrides the proxy defined in the application attributes.
- `p_transfer_timeout`: The amount of time in seconds to wait for a response.
- `p_body`: The HTTP payload to be sent as CLOB.
- `p_body_blob`: The HTTP payload to be sent as binary BLOB. For example, posting a file.
- `p_parm_name`: The name of the parameters to be used in name/value pairs.
- `p_parm_value`: The value of the parameters to be used in name/value pairs.
- `p_wallet_path`: The file system path to a wallet if the URL endpoint is https. For example, file:/usr/home/oracle/WALLETS. The wallet path provided overrides the wallet defined in the instance settings.
- `p_wallet_pwd`: The password to access the wallet.
- `p_https_host`: The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request.
- `p_credential_static_id`: The name of the Web Credentials to be used. Web Credentials are configured in Workspace Utilities.
- `p_token_url`: For token-based authentication flows (like OAUTH2): The URL where to get the token from.
- `p_oauth_scope`: The OAuth scope to be used for this request. APEX will use or request an access token with the specified scope. Separate multiple scopes with blanks.

**Returns:** The REST service response as a CLOB.

**Example**

```plsql
declare
l_clob    CLOB;
begin
l_clob := apex_web_service.make_rest_request(
p_url => 'http://us.music.yahewapis.com/video/v1/list/published/popular',
p_http_method => 'GET',
p_parm_name => apex_string.string_to_table('appid:format'),
p_parm_value => apex_string.string_to_table('xyz:xml'));
end;
```

### `make_rest_request_b (function)`

```plsql
function make_rest_request_b(
    p_url                  in varchar2,
    p_http_method          in varchar2,
    p_username             in varchar2                default null,
    p_password             in varchar2                default null,
    p_scheme               in varchar2                default 'Basic',
    p_proxy_override       in varchar2                default null,
    p_transfer_timeout     in number                  default 180,
    p_body                 in clob                    default empty_clob(),
    p_body_blob            in blob                    default empty_blob(),
    p_parm_name            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_parm_value           in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_wallet_path          in varchar2                default null,
    p_wallet_pwd           in varchar2                default null,
    p_https_host           in varchar2                default null,
    p_credential_static_id in varchar2                default null,
    p_token_url            in varchar2                default null,
    p_oauth_scope          in varchar2                default null )
    return blob;
```

This function invokes a RESTful style Web service supplying either name-value pairs, a character-based payload, or a binary payload, and returns the response in a BLOB.

**Parameters**

- `p_url`: The URL endpoint of the Web service.
- `p_http_method`: The HTTP Method to use, PUT, POST, GET, HEAD or DELETE.
- `p_username`: The username if basic authentication is required for this service.
- `p_password`: The password if basic authentication is required for this service.
- `p_scheme`: The authentication scheme, Basic (default) or AWS or Digest or `OAUTH_CLIENT_CRED`, if supported by your database release.
- `p_proxy_override`: The proxy to use for the request. The proxy supplied overrides the proxy defined in the application attributes.
- `p_transfer_timeout`: The amount of time in seconds to wait for a response.
- `p_body`: The HTTP payload to be sent as CLOB.
- `p_body_blob`: The HTTP payload to be sent as binary BLOB. For example, posting a file.
- `p_parm_name`: The name of the parameters to be used in name/value pairs.
- `p_parm_value`: The value of the parameters to be used in name/value pairs.
- `p_wallet_path`: The filesystem path to a wallet if the URL endpoint is HTTPS. For example,
- `p_wallet_pwd`: The password to access the wallet.
- `p_https_host`: The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request.
- `p_credential_static_id`: The name of the Web Credentials to be used. Web Credentials are configured in Workspace Utilities.
- `p_token_url`: For token-based authentication flows (like OAuth2): The URL where to get the token from.
- `p_oauth_scope`: The OAuth scope to be used for this request. APEX will use or request an access token with the specified scope. Separate multiple scopes with blanks.

**Returns:** The REST service response as a BLOB.

**Example**

```plsql
declare
l_blob    BLOB;
begin
l_blob := apex_web_service.make_rest_request_b(
p_url => 'http://us.music.yahewapis.com/video/v1/list/published/popular',
p_http_method => 'GET',
p_parm_name => apex_string.string_to_table('appid:format'),
p_parm_value => apex_string.string_to_table('xyz:xml'));
end;
```
