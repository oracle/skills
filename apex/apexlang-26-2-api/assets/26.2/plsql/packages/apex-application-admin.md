# APEX_APPLICATION_ADMIN

Source: `core/wwv_flow_application_admin_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_APPLICATION_ADMIN_API`.

The `APEX_APPLICATION_ADMIN` package provides APIs to modify application attributes of installed Oracle APEX applications.

Full package contracts: [APEX_APPLICATION_ADMIN](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_APPLICATION_ADMIN.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `create_working_copy (function)`

```plsql
function create_working_copy (
    p_application_id           in number,
    p_working_copy_name        in varchar2,
    p_working_copy_description in varchar2 default null )
    return number;
```

Create a working copy of an accessible main application and return its ID. A repeated request with the same name for the same main application raises an error and does not create another working copy.

**Parameters**

- `p_application_id`: ID of the source application.
- `p_working_copy_name`: Name of the new working copy.
- `p_working_copy_description`: Optional description of the working copy.

**Returns:** The ID of the new working copy application. Raises: An access, validation, or duplicate-name error when the request is not permitted.

### `deep_sec_is_enabled (function)`

```plsql
function deep_sec_is_enabled(
    p_application_id    in number )
    return boolean;
```

Use this function to determine whether Deep Data Security is enabled for this app.

**Parameters**

- `p_application_id`: The application ID.

**Example**

```plsql
declare
l_deep_sec_enabled boolean;
begin
l_deep_sec_enabled := apex_application_admin.deep_sec_is_enabled(
p_application_id => 100 );
end;
/
```

### `deinstall_supporting_objects (procedure)`

```plsql
procedure deinstall_supporting_objects (
    p_application_id in number );
```

Deinstalls the supporting objects for an application. Raises an error if the deinstall script cannot be processed. Installation errors can be retrieved with GET_SUPPORTING_OBJECTS_ERRORS.

**Parameters**

- `p_application_id`: The application ID.

### `get_application_alias (function)`

```plsql
function get_application_alias (
    p_application_id in number )
    return varchar2;
```

Get the application alias.

**Parameters**

- `p_application_id`: The application ID.

### `get_application_name (function)`

```plsql
function get_application_name (
    p_application_id in number )
    return varchar2;
```

This function retrieves the application name.

**Parameters**

- `p_application_id`: The application ID

### `get_application_status (function)`

```plsql
function get_application_status (
    p_application_id in number )
return t_app_status;
```

Get the application status (for example, Available, Unavailable, etc.). The returned value is of type `t_app_status`.

**Parameters**

- `p_application_id`: The application ID.

### `get_application_version (function)`

```plsql
function get_application_version (
   p_application_id in number )
return varchar2;
```

This function retrieves the version of an application.

**Parameters**

- `p_application_id`: The application ID.

### `get_authentication_scheme (function)`

```plsql
function get_authentication_scheme (
    p_application_id in number )
    return varchar2;
```

Get the authentication scheme of an application.

**Parameters**

- `p_application_id`: The application ID

### `get_build_option_status (function)`

```plsql
function get_build_option_status (
    p_application_id   in number,
    p_id               in number )
return t_build_option_status;
```

**Parameters**

- `p_application_id`: The application ID
- `p_id`: The build option ID

### `get_build_option_status (function)`

```plsql
function get_build_option_status (
    p_application_id    in number,
    p_build_option_name in varchar2 )
return t_build_option_status;
```

**Parameters**

- `p_application_id`: The application ID
- `p_build_option_name`: The build option Static ID.

### `get_build_status (function)`

```plsql
function get_build_status (
    p_application_id in number )
    return t_build_status;
```

This function retrieves the application build status.

**Parameters**

- `p_application_id`: The application ID.

### `get_deep_sec_application_scope (function)`

```plsql
function get_deep_sec_application_scope(
    p_application_id    in number )
    return varchar2;
```

Use this function to get the Applicatio Scope configured for Deep Data Security.

**Parameters**

- `p_application_id`: The application ID.

**Example**

```plsql
declare
l_application_scope varchar2(32767);
begin
l_application_scope := apex_application_admin.get_deep_sec_application_scope(
p_application_id => 100 );
end;
/
```

### `get_deep_sec_db_resource_scope (function)`

```plsql
function get_deep_sec_db_resource_scope(
    p_application_id    in number )
    return varchar2;
```

Use this function to get the Database Resource Scope configured for Deep Data Security.

**Parameters**

- `p_application_id`: The application ID.

**Example**

```plsql
declare
l_db_resource_scope varchar2(32767);
begin
l_db_resource_scope := apex_application_admin.get_deep_sec_db_resource_scope(
p_application_id => 100 );
end;
/
```

### `get_file_storage (function)`

```plsql
function get_file_storage (
   p_application_id in number )
return varchar2;
```

Get the static ID of the file storage remote server of an application. If database file storage is used, NULL is returned.

**Parameters**

- `p_application_id`: The ID of the application.

**Returns:** The static ID of the file storage remote server, if OCI file storage is used. NULL otherwise.

### `get_global_notification (function)`

```plsql
function get_global_notification(
    p_application_id in number )
return varchar2;
```

Get the global notification message. This is the message returned for the `#GLOBAL_NOTIFICATION#` substitution string.

**Parameters**

- `p_application_id`: The application ID

### `get_image_prefix (function)`

```plsql
function get_image_prefix (
    p_application_id in number )
    return varchar2;
```

This function retrieves the application image prefix.

**Parameters**

- `p_application_id`: The application ID.

### `get_max_scheduler_jobs (function)`

```plsql
function get_max_scheduler_jobs(
    p_application_id     in number )
    return number;
```

This function fetches the application attribute "Maximum Scheduler Jobs", which indicates how many scheduler jobs can run at the same time to execute background page processes.

**Parameters**

- `p_application_id`: The application ID

### `get_no_proxy_domains (function)`

```plsql
function get_no_proxy_domains (
    p_application_id in number )
    return varchar2;
```

Retrieves the "No Proxy Domains" attribute of an application.

**Parameters**

- `p_application_id`: The application ID.

**Returns:** A comma delimited list of domains for which the proxy server should not be used. The "No Proxy Domains" attribute must be 500 characters or less.

### `get_parsing_schema (function)`

```plsql
function get_parsing_schema (
    p_application_id in number )
    return varchar2;
```

Get the parsing schema ("owner") of an application.

**Parameters**

- `p_application_id`: The application ID

### `get_pass_ecid (function)`

```plsql
function get_pass_ecid (
    p_application_id in number )
    return boolean;
```

This function retrieves the application security attribute "Pass ECID" (Execution Context ID). This attribute indicates whether to pass the ECID to the external web services for end-to-end tracing.

**Parameters**

- `p_application_id`: The application ID

### `get_proxy_server (function)`

```plsql
function get_proxy_server (
    p_application_id in number )
    return varchar2;
```

This function retrieves the proxy server attribute of an application.

**Parameters**

- `p_application_id`: The application ID.

**Example**

```plsql
declare
l_proxy_server varchar2(255);
begin
l_proxy_server := apex_application_admin.get_proxy_server (
p_application_id => 100 );
end;
```

### `get_supporting_objects_errors (function)`

```plsql
function get_supporting_objects_errors
    return wwv_flow_t_varchar2;
```

Returns errors occurred in the recent supporting-object installation or deinstallation.

**Returns:** The errors from the most recent supporting-object installation or deinstallation.

### `get_theme_file_prefix (function)`

```plsql
function get_theme_file_prefix(
    p_application_id  in number,
    p_theme_number    in number )
    return varchar2;
```

Use this function to get File Prefix of a Theme using the Theme Number

**Parameters**

- `p_application_id`: The application ID
- `p_theme_number`: Theme Number

**Example**

```plsql
declare
l_file_prefix varchar2(255);
begin
l_file_prefix := apex_application_admin.get_theme_file_prefix (
p_application_id  => 100,
p_theme_number    => 42 );
end;
/
```

### `get_theme_file_prefix (function)`

```plsql
function get_theme_file_prefix(
    p_application_id  in number,
    p_theme_static_id in varchar2 )
    return varchar2;
```

Use this function to get File Prefix of a Theme using the Theme Static ID

**Parameters**

- `p_application_id`: The application ID
- `p_theme_static_id`: Theme Static ID

**Example**

```plsql
declare
l_file_prefix varchar2(255);
begin
l_file_prefix := apex_application_admin.get_theme_file_prefix (
p_application_id  => 100,
p_theme_static_id => 'universal-theme' );
end;
/
```

### `install_supporting_objects (procedure)`

```plsql
procedure install_supporting_objects (
    p_application_id in number );
```

Installs the supporting objects for an application. Calling the procedure is always successful. All prerequisite, validation, or installation errors are returned by a call to GET_SUPPORTING_OBJECTS_ERRORS.

### `lock_application (procedure)`

```plsql
procedure lock_application (
    p_application_id in number,
    p_lock_as_user   in varchar2,
    p_lock_comment   in varchar2 );
```

PUBLIC APIs Lock an application as the specified workspace developer or administrator. A repeated request by the same developer succeeds and updates the lock comment when supplied. A request for an application locked by another developer raises an…

**Parameters**

- `p_application_id`: ID of the application to lock.
- `p_lock_as_user`: Existing workspace developer or administrator to record as the application lock owner.
- `p_lock_comment`: Optional comment associated with the lock.

### `set_application_alias (procedure)`

```plsql
procedure set_application_alias (
    p_application_id    in number,
    p_application_alias in varchar2 );
```

This procedure sets the application alias.

**Parameters**

- `p_application_id`: The application ID
- `p_application_alias`: The application alias. Maximum 255 characters. Cannot be null.

### `set_application_name (procedure)`

```plsql
procedure set_application_name (
    p_application_id   in number,
    p_application_name in varchar2 );
```

Set the application name.

**Parameters**

- `p_application_id`: The application ID
- `p_application_name`: The application name. Maximum 255 characters. Cannot be null.

### `set_application_status (procedure)`

```plsql
procedure set_application_status (
    p_application_id            in number,
    p_application_status        in t_app_status,
    p_allowed_users_list        in wwv_flow_t_varchar2 default null,
    p_message                   in varchar2 default null,
    p_plsql_code                in varchar2 default null,
    p_redirect_url              in varchar2 default null );
```

Set the status of the application.

**Parameters**

- `p_application_id`: The application ID.
- `p_application_status`: The new status to set application to. Values include: + apex_application_admin.c_app_available - Application is available with no restrictions. + apex_application_admin.c_app_available_with_edit_link - Application is…
- `p_allowed_users_list`: An `apex_t_varchar2` list of users which are allowed to access the application when `p_application_status` = `c_app_restricted_access`.
- `p_message`: Message shown to users when `p_application_status` = `c_app_unavailable`.
- `p_plsql_code`: Message shown to users when `p_application_status` = `c_app_unavailable_show_plsql`.
- `p_redirect_url`: URL to redirect to when `p_application_status` = `c_app_unavailable_redirect`.

### `set_application_version (procedure)`

```plsql
procedure set_application_version (
   p_application_id in number,
   p_version        in varchar2 );
```

This procedure sets the version of an application.

**Parameters**

- `p_application_id`: The application ID
- `p_version`: The version information. Maximum 255 characters.

### `set_authentication_scheme (procedure)`

```plsql
procedure set_authentication_scheme (
    p_application_id in number,
    p_name           in varchar2 );
```

This procedure sets the authentication scheme of an application. Please specify the Static ID of the authentication scheme. Note: If APEX can't find a matching authentication scheme by Static ID, it checks for matching authentication scheme by name. This is done for backward compatibility.

**Parameters**

- `p_application_id`: The application ID
- `p_name`: The name of the authentication scheme to be activated. The authentication scheme must exist in the application. If p_name is null, the active authentication scheme will remain unchanged.

### `set_build_option_status (procedure)`

```plsql
procedure set_build_option_status (
    p_application_id   in number,
    p_id               in number,
    p_build_status     in t_build_option_status );
```

**Parameters**

- `p_id`: The build option ID.
- `p_build_status`: Status with possible values: + apex_application_admin.c_build_option_status_include + apex_application_admin.c_build_option_status_exclude

### `set_build_option_status (procedure)`

```plsql
procedure set_build_option_status (
    p_application_id   in number,
    p_static_id        in varchar2,
    p_build_status     in t_build_option_status );
```

**Parameters**

- `p_application_id`: The application ID.
- `p_static_id`: The build option Static ID.
- `p_build_status`: Status with possible values: + apex_application_admin.c_build_option_status_include + apex_application_admin.c_build_option_status_exclude

### `set_build_status (procedure)`

```plsql
procedure set_build_status (
    p_application_id in number,
    p_build_status   in t_build_status );
```

This procedure sets the application build status.

**Parameters**

- `p_application_id`: The application ID
- `p_build_status`: The new build status to set application to. Values include: - `RUN_AND_BUILD` - Developers and users can both run and develop the application. - `RUN_ONLY` - Users can only run the application. Developers cannot edit…

### `set_deep_sec (procedure)`

```plsql
procedure set_deep_sec(
    p_application_id    in number,
    p_enabled           in boolean,
    p_db_resource_scope in varchar2 default null,
    p_application_scope in varchar2 default null );
```

Use this procedure to control whether the application uses Deep Data Security.

**Parameters**

- `p_application_id`: The application ID.
- `p_enabled`: Whether the app uses Deep Data Security or not.
- `p_db_resource_scope`: OAuth scope of the Oracle Database registration within the identity provider.
- `p_application_scope`: OAuth scope of the Application registration within the identity provider. When `p_enabled` is passed as `TRUE`, non-NULL values must be passed for both `p_db_resource_scope` and `p_application_scope` parameters. If…

**Example**

```plsql
begin
apex_application_admin.set_deep_sec(
p_application_id    => 100,
p_enabled           => true,
p_db_resource_scope => 'OracleDBAudience_DBScope',
p_application_scope => 'APEXAppAudience_AppScope' );
end;
/
```

### `set_file_storage (procedure)`

```plsql
procedure set_file_storage (
    p_application_id          in number,
    p_storage_type            t_storage_type,
    p_remote_server_static_id in varchar2         default null,
    p_migrate_files           in boolean          default false );
```

Use this procedure to set the file storage type to use either the local database or OCI Object store. If Object store is chosen, make sure to pass the static ID of the remote server pointing to the object store bucket.

**Parameters**

- `p_application_id`: The ID of the application.
- `p_remote_server_static_id`: Static ID of the remote server, if OCI is used.
- `p_migrate_files`: If true, migrate application files from the application export to specified file storage server.

### `set_global_notification (procedure)`

```plsql
procedure set_global_notification(
    p_application_id              in number,
    p_global_notification_message in varchar2 );
```

Set the global notification message. This is the message returned for the `#GLOBAL_NOTIFICATION#` substitution string.

**Parameters**

- `p_application_id`: The application ID
- `p_global_notification_message`: The new global notification message

### `set_image_prefix (procedure)`

```plsql
procedure set_image_prefix (
    p_application_id in number,
    p_image_prefix   in varchar2 );
```

This procedure sets the application image prefix.

**Parameters**

- `p_application_id`: The application ID.
- `p_image_prefix`: The image prefix. Maximum 255 characters.

### `set_max_scheduler_jobs (procedure)`

```plsql
procedure set_max_scheduler_jobs(
    p_application_id     in number,
    p_max_scheduler_jobs in number );
```

Set the application attribute "Maximum Scheduler Jobs", which indicates how many Database Scheduler jobs can run at the same time to execute background page processes.

**Parameters**

- `p_application_id`: The application ID
- `p_max_scheduler_jobs`: Maximum number of scheduler jobs running for this application at the same time. The following example sets the maximum scheduler jobs for application 100 to 5. begin apex_application_admin.set_max_scheduler_jobs(100,…

### `set_parsing_schema (procedure)`

```plsql
procedure set_parsing_schema (
    p_application_id in number,
    p_schema         in varchar2 );
```

Set the parsing schema ("owner") of an application. The schema must exist and be mapped to the workspace.

**Parameters**

- `p_application_id`: The application ID
- `p_schema`: The schema name.

### `set_pass_ecid (procedure)`

```plsql
procedure set_pass_ecid (
    p_application_id in number,
    p_pass_ecid      in boolean );
```

This procedure sets the application Security attribute "Pass ECID" (Execution Context ID). This attribute indicates whether to pass the ECID to the external web services for end-to-end tracing.

**Parameters**

- `p_application_id`: The application ID
- `p_pass_ecid`: Boolean value (true or false)

### `set_proxy_server (procedure)`

```plsql
procedure set_proxy_server (
    p_application_id   in number,
    p_proxy_server     in varchar2,
    p_no_proxy_domains in varchar2 default null );
```

Set the proxy server attributes of an application.

**Parameters**

- `p_application_id`: The application ID
- `p_proxy_server`: The proxy server. There is no default value. Maximum 255 characters. The value must not include any protocol prefix such as http://. For example: `www-proxy.example.com`
- `p_no_proxy_domains`: Comma delimited list of domains for which the proxy server should not be used. Default value is null. Cannot be more than 500 characters.

### `set_remote_server (procedure)`

```plsql
procedure set_remote_server(
    p_static_id        in varchar2,
    p_base_url         in varchar2,
    p_https_host       in varchar2 default null,
    p_default_database in varchar2 default null,
    p_mysql_sql_modes  in varchar2 default null,
    p_ords_timezone    in varchar2 default null,
    p_ai_model_name    in varchar2 default null,
    p_ai_http_headers  in clob     default null,
    p_ai_attributes    in clob     default null,
    p_ai_max_tokens    in number   default null );
```

Use this procedure to set Base URL, HTTPS Host, and other attributes for remote servers. Remote Servers are identified by their Static ID.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.
- `p_base_url`: New Base URL to use for this remote server object.
- `p_https_host`: New HTTPS Host Property to use for this remote server object.
- `p_default_database`: Default database to use when connecting. Currently only supported for MySQL databases.
- `p_mysql_sql_modes`: SQL modes to use when connecting to a MySQL database.
- `p_ords_timezone`: Time zone which the remote ORDS server runs in. Only relevant for REST Enabled SQL services, when remote ORDS does not run in UTC time zone.
- `p_ai_model_name`: The AI model to use when requesting a response from a Generative AI Service.
- `p_ai_http_headers`: HTTP headers to use when making a request to a Generative AI Service.
- `p_ai_attributes`: Attributes in JSON format to use when making a request to a Generative AI Service.
- `p_ai_max_tokens`: Maximum number of tokens in a rolling 24 hour window APEX is allowed to make to this Generative AI Service

### `set_theme_file_prefix (procedure)`

```plsql
procedure set_theme_file_prefix(
    p_application_id in number,
    p_theme_number   in number,
    p_file_prefix    in varchar2 );
```

Use this procedure to update File Prefix of a Theme using the Theme Number

**Parameters**

- `p_application_id`: The application ID
- `p_theme_number`: Theme Number for which file prefix should be updated
- `p_file_prefix`: File Prefix. It determines the virtual path the web server uses to point to the files of the theme

**Example**

```plsql
begin
apex_application_admin.set_theme_file_prefix (
p_application_id   => 100,
p_theme_number     => 42,
p_file_prefix      => 'https://example.com/themefiles/');
end;
/
```

### `set_theme_file_prefix (procedure)`

```plsql
procedure set_theme_file_prefix(
    p_application_id  in number,
    p_theme_static_id in varchar2,
    p_file_prefix     in varchar2 );
```

Use this procedure to update File Prefix of a Theme using the Theme Static ID

**Parameters**

- `p_application_id`: The application ID
- `p_theme_static_id`: Theme Static ID for which file prefix should be updated
- `p_file_prefix`: File Prefix. It determines the virtual path the web server uses to point to the files of the theme

**Example**

```plsql
begin
apex_application_admin.set_theme_file_prefix (
p_application_id   => 100,
p_theme_static_id  => 'universal-theme',
p_file_prefix      => 'https://example.com/themefiles/');
end;
/
```

### `unlock_application (procedure)`

```plsql
procedure unlock_application (
    p_application_id in number,
    p_unlock_as_user in varchar2 default null );
```

Unlock an application. When p_unlock_as_user is null, repeated calls for an unlocked application are successful.

**Parameters**

- `p_application_id`: ID of the application to unlock.
- `p_unlock_as_user`: Optional expected lock owner. When supplied, the application must be locked by this user, case-insensitively.
