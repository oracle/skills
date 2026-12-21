# APEX_APPLICATION_INSTALL routines, part 1

[API index](./apex-application-install.md) · Source `core/wwv_flow_application_install.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_APPLICATION_INSTALL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_APPLICATION_INSTALL.html).

### `add_data_reporter_remap (procedure)`

```plsql
procedure add_data_reporter_remap (
    p_schema_from in varchar2,
    p_schema_to   in varchar2 );
```

Use this procedure to remap a data reporter object owner when importing a dataset or reporting app.

**Parameters**

- `p_schema_from`: The source schema to map from.
- `p_schema_to`: The target schema we are mapping to.

### `clear_all (procedure)`

```plsql
procedure clear_all;
```

This procedure clears all values currently maintained in the APEX_APPLICATION_INSTALL package.

### `clear_dataset_import_modes (procedure)`

```plsql
procedure clear_dataset_import_modes;
```

This procedure clears all dataset import mode settings configured using the APEX_APPLICATION_INSTALL package.

### `clear_data_reporter_remap (procedure)`

```plsql
procedure clear_data_reporter_remap;
```

This procedure clears all values for remapped data reporter schemas in the APEX_APPLICATION_INSTALL package.

### `deep_sec_is_enabled (function)`

```plsql
function deep_sec_is_enabled
    return boolean;
```

Use this function to get the Deep Data Security configuration which overrides the default.

**Example**

```plsql
declare
l_deep_sec_enabled boolean;
begin
l_deep_sec_enabled := apex_application_install.deep_sec_is_enabled;
end;
/
```

### `generate_application_id (procedure)`

```plsql
procedure generate_application_id;
```

This procedure generates an available application ID on the instance and sets the application ID in APEX_APPLICATION_INSTALL.

### `generate_offset (procedure)`

```plsql
procedure generate_offset;
```

This procedure generates the offset value used during application import. Use the offset value to ensure that the metadata for the Oracle APEX application definition does not collide with other metadata on the instance. For a new application installation, it…

### `get_application_alias (function)`

```plsql
function get_application_alias
    return varchar2;
```

This function gets the application alias for the application to be imported. This is only used if the application to be imported has an alias specified. An application alias must be unique within a workspace. Oracle recommends that the alias is also unique…

### `get_application_id (function)`

```plsql
function get_application_id
    return number;
```

Use this function to get the application ID of the application to be imported. The application ID should either not exist in the instance or, if it does exist, must be in the workspace where the application is being imported to.

### `get_application_name (function)`

```plsql
function get_application_name
    return varchar2;
```

This function gets the application name of the application being imported.

### `get_authentication_scheme (function)`

```plsql
function get_authentication_scheme
    return varchar2;
```

Use this function to retrieve the authentication scheme name that should override the default.

### `get_auto_install_sup_obj (function)`

```plsql
function get_auto_install_sup_obj
    return boolean;
```

Use this function to get the automatic install of supporting objects setting used during the import of an application. This setting is valid only for command line installs. If the setting is set to TRUE and the application export contains supporting objects,…

### `get_build_status (function)`

```plsql
function get_build_status
    return varchar2;
```

Use this function to retrieve the build status that should override the default.

### `get_dataset_import_mode (function)`

```plsql
function get_dataset_import_mode(
    p_static_id in varchar2 )
    return t_dataset_import_mode;
```

Use this function to get the dataset import mode for the supplied dataset. If no import mode has been set, this function will return null.

**Parameters**

- `p_static_id`: Static ID used to reference the dataset.

### `get_data_reporter_remap (function)`

```plsql
function get_data_reporter_remap (
    p_schema_from in varchar2 )
    return varchar2;
```

Use this function to get the remapped schema (`owner`) for the supplied schema.

**Parameters**

- `p_schema_from`: The source schema to map from.

### `get_deep_sec_application_scope (function)`

```plsql
function get_deep_sec_application_scope
    return varchar2;
```

Use this function to get the Deep Data Security application scope value, which overrides the default.

**Example**

```plsql
declare
l_application_scope varchar2(32767);
begin
l_application_scope := apex_application_install.get_deep_sec_application_scope;
end;
/
```

### `get_deep_sec_db_resource_scope (function)`

```plsql
function get_deep_sec_db_resource_scope
    return varchar2;
```

Use this function to get the Deep Data Security database resource scope value, which overrides the default.

**Example**

```plsql
declare
l_db_resource_scope varchar2(32767);
begin
l_db_resource_scope := apex_application_install.get_deep_sec_db_resource_scope;
end;
/
```

### `get_image_prefix (function)`

```plsql
function get_image_prefix
    return varchar2;
```

This function gets the image prefix of the import application. Most Application Express instances use the default image prefix of `/i/`.

### `get_info (function)`

```plsql
function get_info (
    p_source in wwv_flow_t_export_files )
    return t_file_info;
```

Use this function to retrieve install information from a source file.

**Parameters**

- `p_source`: The source code, a table of (name, contents) with a single record for normal APEX applications or multiple records for applications that were split when exporting. Note that passing multiple applications is not…

**Returns:** This function returns information about the application that can be used to configure the installation. Raises: WWV_FLOW_IMP_PARSER.RUN_STMT_ERROR: The source contains invalid statements.

### `get_keep_background_execs (function)`

```plsql
function get_keep_background_execs
    return boolean;
```

This function checks if background executions will be preserved or deleted on upgrades. Defaults to false, which means that all background executions will be aborted and deleted on application upgrade.

### `get_keep_sessions (function)`

```plsql
function get_keep_sessions
    return boolean;
```

This function finds out if sessions and session state will be preserved or deleted on upgrades.

### `get_max_scheduler_jobs (function)`

```plsql
function get_max_scheduler_jobs return number;
```

Use this function to get the maximum background processing jobs attribute during application import.

### `get_no_proxy_domains (function)`

```plsql
function get_no_proxy_domains
    return varchar2;
```

Use this function to get the no proxy domains attribute of an application to be imported.

**Returns:** Comma delimited list of domains for which the proxy server should not be used.

### `get_offset (function)`

```plsql
function get_offset
    return number;
```

Use function to get the offset value used during the import of an application.

### `get_pass_ecid (function)`

```plsql
function get_pass_ecid
    return boolean;
```

Use this function to retrieve the pass ECID attribute value that overrides the default.

### `get_proxy (function)`

```plsql
function get_proxy
    return varchar2;
```

Use this function to get the proxy server attribute of an application to be imported.

### `get_remote_server_ai_attrs (function)`

```plsql
function get_remote_server_ai_attrs(
    p_static_id in varchar2 )
    return clob;
```

Use this function to get the AI attributes property to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_ai_headers (function)`

```plsql
function get_remote_server_ai_headers(
    p_static_id in varchar2 )
    return clob;
```

Use this function to get the AI HTTP Headers property to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_ai_maxtokens (function)`

```plsql
function get_remote_server_ai_maxtokens(
    p_static_id in varchar2 )
    return number;
```

Use this function to get the Maximum number of tokens property to be used for a given Generative AI or Vector Provider server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_ai_model (function)`

```plsql
function get_remote_server_ai_model(
    p_static_id in varchar2 )
    return varchar2;
```

Use this function to get the AI model name property to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_ai_oci_comp (function)`

```plsql
function get_remote_server_ai_oci_comp(
    p_static_id in varchar2 )
    return varchar2;
```

Use this function to get the Oracle Cloud Infrastructure compartment ID property to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_ai_oci_endpt (function)`

```plsql
function get_remote_server_ai_oci_endpt(
    p_static_id in varchar2 )
    return varchar2;
```

Use this function to get the Oracle Cloud Infrastructure dedicated endpoint ID property to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_ai_oci_proj (function)`

```plsql
function get_remote_server_ai_oci_proj(
    p_static_id in varchar2 )
    return varchar2;
```

Use this function to get the Oracle Cloud Infrastructure Project ID property to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_ai_oci_srvmd (function)`

```plsql
function get_remote_server_ai_oci_srvmd(
    p_static_id in varchar2 )
    return varchar2;
```

Use this function to get the Oracle Cloud Infrastructure serving mode property to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_base_url (function)`

```plsql
function get_remote_server_base_url(
    p_static_id in varchar2 )
    return varchar2;
```

Use this function to get the Base URL property to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_default_db (function)`

```plsql
function get_remote_server_default_db(
    p_static_id in varchar2 )
    return varchar2;
```

Use this function to get the default database to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_https_host (function)`

```plsql
function get_remote_server_https_host(
    p_static_id in varchar2 )
    return varchar2;
```

Use this function to get the HTTPS Host property to be used for a given remote server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_remote_server_sql_mode (function)`

```plsql
function get_remote_server_sql_mode(
    p_static_id in varchar2 )
    return varchar2;
```

Use this function to get the SQL mode to be used for a given remote MySQL server during application import.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.

### `get_rest_source_catalog_group (function)`

```plsql
function get_rest_source_catalog_group
    return varchar2;
```

Use this function to retrieve the name of REST Source Catalog Group which new catalogs will be imported into.

### `get_schema (function)`

```plsql
function get_schema
    return varchar2;
```

Use this function to get the parsing schema (`owner`) of the Application Express application.

### `get_subscription_mapping (function)`

```plsql
function get_subscription_mapping(
    p_from_application_id in number )
    return number;
```

Use this function to get the Application ID of the new subscription source. If there is no mapping found, it will return null

**Parameters**

- `p_from_application_id`: The Application ID of the current subscription source.

**Example**

```plsql
declare
l_app_id number;
begin
l_app_id := apex_application_install.get_subscription_mapping(100);
end;
/
```

### `get_subscription_mode (function)`

```plsql
function get_subscription_mode
    return t_subscription_mode;
```

Use this function to get Subscription Mode setting value.

**Example**

```plsql
declare
l_subscription_mode apex_application_install.t_subscription_mode;
begin
l_subscription_mode := apex_application_install.get_subscription_mode;
end;
/
```

### `get_theme_id (function)`

```plsql
function get_theme_id
    return number;
```

Use this function to retrieve the Theme ID value that overrides the default.

### `get_workspace_id (function)`

```plsql
function get_workspace_id
    return number;
```

Use this function to get the workspace ID for the application to be imported.

### `install (procedure)`

```plsql
procedure install (
    p_source             in wwv_flow_t_export_files default null,
    p_overwrite_existing in boolean                 default false );
```

Use this procedure to install an application. Use the `APEX_APPLICATION_INSTALL.SET`* procedures to configure installation parameters.

**Parameters**

- `p_source`: The source code, a table of (name, contents) with a single record for normal Oracle APEX applications or multiple records for applications that were split when exporting. Note that passing multiple applications is not…
- `p_overwrite_existing`: If FALSE (the default), raise an error instead of overwriting an existing application.

### `remove_application (procedure)`

```plsql
procedure remove_application (
    p_application_id in number );
```

This procedure removes an application from a workspace. Use the `APEX_APPLICATION_INSTALL.SET_%` procedures to configure parameters. Parameters p_application_id: The ID of the application. Raises: WWV_FLOW_API.DELETE_APP_IN_DIFFERENT_WORKSPACE: The…

### `set_application_alias (procedure)`

```plsql
procedure set_application_alias(
    p_application_alias in varchar2 );
```

This procedure sets the application alias for the application to be imported. This is only used if the application to be imported has an alias specified. An application alias must be unique within a workspace and it is recommended to be unique within an…

**Parameters**

- `p_application_alias`: The application alias. The application alias is an alphanumeric identifier. It cannot exceed 255 characters, must be unique within a workspace and, ideally, is unique within an entire instance.

### `set_application_id (procedure)`

```plsql
procedure set_application_id(
    p_application_id in number );
```

Use this procedure to set the application ID of the application to be imported. The application ID should either not exist in the instance or, if it does exist, must be in the workspace where the application is being imported to. This number must be a…

**Parameters**

- `p_application_id`: This is the application ID. The application ID must be a positive integer, and cannot be in the reserved range of application IDs (3000 - 8999). It must be less than 3000 or greater than or equal to 9000.

### `set_application_name (procedure)`

```plsql
procedure set_application_name(
    p_application_name in varchar2 );
```

This procedure sets the application name of the application to be imported.

**Parameters**

- `p_application_name`: This is the application name. The application name cannot be null and cannot be longer than 255 characters.

### `set_authentication_scheme (procedure)`

```plsql
procedure set_authentication_scheme (
    p_name in varchar2 );
```

Use this procedure to override the active authentication scheme for the applications that are about to be installed.

**Parameters**

- `p_name`: The name of the authentication scheme to be activated. This new authentication scheme must exist in the application. If null, the active authentication scheme will remain unchanged.

### `set_auto_install_sup_obj (procedure)`

```plsql
procedure set_auto_install_sup_obj(
    p_auto_install_sup_obj in boolean );
```

This procedure sets the automatic install of supporting objects value used during application import. This setting is valid only for command line installs. If the value is set to TRUE and the application export contains supporting objects, it automatically…

**Parameters**

- `p_auto_install_sup_obj`: The automatic install of supporting objects. BOOLEAN value.

### `set_build_status (procedure)`

```plsql
procedure set_build_status (
    p_build_status in wwv_flow_application_admin_api.t_build_status );
```

Use this function to override the build status for applications that are about to be installed.

**Parameters**

- `p_build_status`: New build status to set application to. Values include: - apex_application_admin.c_build_status_run_and_build Developers and users can both run and develop the application. -…

### `set_dataset_import_mode (procedure)`

```plsql
procedure set_dataset_import_mode(
    p_static_id in varchar2,
    p_mode      in t_dataset_import_mode );
```

This procedure sets the dataset import mode for a supplied dataset that is used to determine whether the dataset is kept or overwritten during import. By default a dataset is retained on import unless explicitly set to be overwritten.

**Parameters**

- `p_static_id`: Static ID used to reference the dataset.
- `p_mode`: Dataset import mode, see `t_dataset_import_mode` constants

### `set_deep_sec (procedure)`

```plsql
procedure set_deep_sec(
    p_enabled           in boolean,
    p_db_resource_scope in varchar2 default null,
    p_application_scope in varchar2 default null );
```

Use this procedure to override the Deep Data Security configuration for applications that are about to be installed.

**Parameters**

- `p_enabled`: Override whether the application uses Deep Data Security or not.
- `p_db_resource_scope`: OAuth scope of the Oracle Database registration within the identity provider.
- `p_application_scope`: OAuth scope of the Application registration within the identity provider. When `p_enabled` is passed as `TRUE`, non-NULL values must be passed for both `p_db_resource_scope` and `p_application_scope` parameters. If…

**Example**

```plsql
begin
apex_application_install.clear_all;
apex_application_install.set_workspace('TARGET_WORKSPACE');
apex_application_install.set_deep_sec(
p_enabled           => true,
p_db_resource_scope => 'OracleDBAudience_DBScope',
p_application_scope => 'APEXAppAudience_AppScope' );
end;
/
@f500.sql
```

### `set_image_prefix (procedure)`

```plsql
procedure set_image_prefix(
    p_image_prefix in varchar2 );
```

This procedure sets the image prefix of the import application. Most Application Express instances use the default image prefix of `/i/`.

**Parameters**

- `p_image_prefix`: The image prefix. It can be a fully qualified domain, like a CDN or another web server, or just a path.

### `set_keep_background_execs (procedure)`

```plsql
procedure set_keep_background_execs (
    p_keep_background_execs in boolean );
```

This procedure preserves background executions associated with the application on upgrades.

**Parameters**

- `p_keep_background_execs`: TRUE if background executions should be kept, FALSE if they should be deleted.

### `set_keep_sessions (procedure)`

```plsql
procedure set_keep_sessions (
    p_keep_sessions in boolean );
```

This procedure preserves sessions associated with the application on upgrades. Parameters p_keep_sessions: FALSE is the default value. TRUE if sessions should be preserved, FALSE if they should be deleted. The instance parameter `KEEP_SESSIONS_ON_UPGRADE`…

### `set_max_scheduler_jobs (procedure)`

```plsql
procedure set_max_scheduler_jobs(
    p_max_scheduler_jobs in number );
```

This procedure sets the maximum background processing jobs attribute of the application to be imported.

**Parameters**

- `p_max_scheduler_jobs`: Maximum number of background processing jobs for the application to be imported.

### `set_offset (procedure)`

```plsql
procedure set_offset(
    p_offset in number );
```

This procedure sets the offset value used during application import. Use the offset value to ensure that the metadata for the Oracle APEX application definition does not collide with other metadata on the instance. For a new application installation, it is…

**Parameters**

- `p_offset`: The offset value. The offset must be a positive integer. In most cases you do not need to specify the offset, and instead, call GENERATE_OFFSET, which generates a large random value and then sets it in the…

### `set_pass_ecid (procedure)`

```plsql
procedure set_pass_ecid (
    p_pass_ecid in boolean );
```

Use this function to override the pass ECID attribute for applications that are about to be installed.

**Parameters**

- `p_pass_ecid`: New pass ECID value to set application to. Values include: - true: Pass the Execution Context ID (ECID) to the external web services for end-to-end tracing. - false: Do not pass the Execution Context ID.

### `set_proxy (procedure)`

```plsql
procedure set_proxy(
    p_proxy            in varchar2,
    p_no_proxy_domains in varchar2 default null );
```

Use this procedure to set the proxy server attributes of an application to be imported.

**Parameters**

- `p_proxy`: The proxy server. There is no default value. The proxy server cannot be more than 255 characters and should not include any protocol prefix such as
- `p_no_proxy_domains`: Comma delimited list of domains for which the proxy server should not be used. The default value is null.
