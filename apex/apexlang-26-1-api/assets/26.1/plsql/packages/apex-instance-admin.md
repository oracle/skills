# APEX_INSTANCE_ADMIN

Source: `core/wwv_flow_instance_admin.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_INSTANCE_ADMIN`.

The `APEX_INSTANCE_ADMIN` package provides utilities for managing an Oracle APEX runtime environment. Use the `APEX_INSTANCE_ADMIN` package to get and set email settings, Oracle Wallet settings, report printing… This…

Full package contracts: [APEX_INSTANCE_ADMIN](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_INSTANCE_ADMIN.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_authorized_url (procedure)`

```plsql
procedure add_authorized_url(
    p_url                 in varchar2,
    p_description         in varchar2 default null );
```

### `add_auto_prov_restrictions (procedure)`

```plsql
procedure add_auto_prov_restrictions (
    p_block_email_patterns in wwv_flow_t_varchar2 default null );
```

This procedure adds blocking email pattern(s) when an instance has auto-provisioning or self-provisioning enabled for workspaces. If auto/self provisioning is disabled, this procedure has no runtime effect.

**Parameters**

- `p_block_email_patterns`: Add one or more email patterns to be added to the `apex_auto_prov_email_patterns` table.

### `add_schema (procedure)`

```plsql
procedure add_schema(
    p_workspace             in varchar2,
    p_schema                in varchar2,
    p_grant_apex_privileges in boolean default false );
```

This procedure adds a schema to a workspace-to-schema mapping.

**Parameters**

- `p_workspace`: The name of the workspace to which the schema mapping is added.
- `p_schema`: The schema to add to the schema to workspace mapping.
- `p_grant_apex_privileges`: Grant the privileges needed by Oracle APEX to this schema. Default `FALSE`.

**Example**

```plsql
begin
apex_instance_admin.add_schema('MY_WORKSPACE','SCOTT',true );
end;
```

### `add_web_entry_point (procedure)`

```plsql
procedure add_web_entry_point (
    p_name    in varchar2,
    p_methods in varchar2 default 'GET'
    );
```

Add a public procedure to the list of objects that can be called via the URL. The parsing schema (typically `APEX_PUBLIC_USER`) must have privileges to execute the procedure. You therefore need to grant `EXECUTE` to `PUBLIC` or the parsing schema.

**Parameters**

- `p_name`: The procedure name, prefixed by package name and schema, unless a public synonym exists.
- `p_methods`: Deprecated. The colon-separated HTTP request methods (`GET, POST`,...). Defaults to `GET`.

### `add_workspace (procedure)`

```plsql
procedure add_workspace(
    p_workspace_id           in number   default null,
    p_workspace              in varchar2,
    p_source_identifier      in varchar2 default null,
    p_primary_schema         in varchar2,
    p_additional_schemas     in varchar2 default null,
    p_rm_consumer_group      in varchar2 default null,
    p_cloud_group_name       in varchar2 default null,
    p_cloud_service_name     in varchar2 default null,
    p_host_prefix            in varchar2 default null,
    p_workspace_type         in varchar2 default null
    );
```

Adds a workspace to an Oracle APEX instance.

**Parameters**

- `p_workspace_id`: The ID to uniquely identify the workspace in an APEX instance. This may be left null and a new unique ID is assigned.
- `p_workspace`: The name of the workspace to be added.
- `p_source_identifier`: A short identifier for the workspace used when synchronizing feedback between different instances.
- `p_primary_schema`: The primary database schema to associate with the new workspace.
- `p_additional_schemas`: A colon-delimited list of additional schemas to associate with this workspace.
- `p_rm_consumer_group`: Resource Manager consumer group which is used when executing applications of this workspace.
- `p_cloud_group_name`: Internal. Desupported.
- `p_cloud_service_name`: Internal. Desupported.
- `p_host_prefix`: If set, users can only navigate to an application if the URL's hostname part contains this value.
- `p_workspace_type`: Internal. Desupported.

### `archive_workspace (procedure)`

```plsql
procedure archive_workspace(
    p_workspace        in varchar2 default null,
    p_schema           in varchar2 default null,
    p_apps_only        in varchar2 default 'N');
```

### `create_cloud_credential (procedure)`

```plsql
procedure create_cloud_credential(
    p_credential_name       in varchar2,
    p_user_ocid             in varchar2,
    p_tenancy_ocid          in varchar2,
    p_private_key           in varchar2,
    p_fingerprint           in varchar2 );
```

This procedure creates a new DBMS_CLOUD OCI API Key credential. The procedure creates a credential in DBMS_CLOUD using `DBMS_CLOUD.CREATE_CREDENTIAL`.

**Parameters**

- `p_credential_name`: Name for the credential.
- `p_user_ocid`: Oracle Cloud identifier (OCID) for the user.
- `p_tenancy_ocid`: Oracle Cloud identifier (OCID) for the tenancy.
- `p_private_key`: Private key.
- `p_fingerprint`: Fingerprint for the API key.

### `create_or_update_admin_user (procedure)`

```plsql
procedure create_or_update_admin_user (
    p_username in varchar2,
    p_email    in varchar2,
    p_password in varchar2 );
```

**Parameters**

- `p_username`: The username.
- `p_email`: The user's email address.
- `p_password`: The user's new password.

### `create_or_update_admin_user (procedure)`

```plsql
procedure create_or_update_admin_user (
    p_username in varchar2 );
```

**Parameters**

- `p_username`: The username.

### `create_schema_exception (procedure)`

```plsql
procedure create_schema_exception (
    p_schema    in varchar2,
    p_workspace in varchar2 );
```

This procedure creates an exception which allows the assignment of a restricted schema to a specific workspace.

**Parameters**

- `p_schema`: The schema.
- `p_workspace`: The workspace.

### `db_signature (function)`

```plsql
function db_signature
    return varchar2;
```

This function computes the current database signature value.

### `disable_workspace (procedure)`

```plsql
procedure disable_workspace(
    p_workspace        in varchar2 default null );
```

### `drop_cloud_credential (procedure)`

```plsql
procedure drop_cloud_credential(
    p_credential_name       in varchar2 );
```

This procedure drops an existing DBMS_CLOUD OCI API Key credential. The procedure drops a credential in DBMS_CLOUD using `DBMS_CLOUD.DROP_CREDENTIAL`.

**Parameters**

- `p_credential_name`: Name for credential.

### `enable_workspace (procedure)`

```plsql
procedure enable_workspace(
    p_workspace        in varchar2 default null );
```

### `exists_parameter (function)`

```plsql
function exists_parameter (
    p_parameter            in varchar2 )
    return boolean;
```

Check whether an instance parameter exists ARGUMENTS p_parameter parameter name RETURNS true if the parameter exists, false otherwise

### `free_workspace_app_ids (procedure)`

```plsql
procedure free_workspace_app_ids (
    p_workspace_id in number );
```

This procedure removes the reservation of application IDs for a given workspace ID. Use this procedure to undo a reservation when the reservation is not necessary anymore because it happened by mistake or the workspace no longer exists.

**Parameters**

- `p_workspace_id`: The unique ID of a workspace.

### `get_authorized_urls (function)`

```plsql
function get_authorized_urls return wwv_flow_global.vc_arr2;
```

### `get_parameter (function)`

```plsql
function get_parameter(
    p_parameter           in varchar2 )
    return varchar2;
```

This function retrieves the value of a parameter used in administering a runtime environment.

**Parameters**

- `p_parameter`: The name of the instance parameter to be retrieved. See `Available Parameter Values`.

**Returns:** The parameter value.

### `get_schemas (function)`

```plsql
function get_schemas(
    p_workspace           in varchar2 )
return varchar2;
```

The `GET_SCHEMAS` function retrieves a comma-delimited list of schemas that are mapped to a given workspace.

**Parameters**

- `p_workspace`: The name of the workspace from which to retrieve the schema list.

**Example**

```plsql
declare
l_val varchar2(4000);
begin
l_val :=apex_instance_admin.get_schemas('MY_WORKSPACE');
dbms_output.put_line('the schemas for my workspace: '||l_val);
end;
```

### `get_workspace_parameter (function)`

```plsql
function get_workspace_parameter(
    p_workspace           in varchar2,
    p_parameter           in varchar2 )
    return varchar2;
```

Gets the workspace parameter.

**Parameters**

- `p_workspace`: The name of the workspace from which you are getting the workspace parameter.
- `p_parameter`: The name of the parameter to get. Parameter names include: - ACCOUNT_LIFETIME_DAYS - AI_IS_ENABLED - ALLOW_HOSTING_EXTENSIONS - ALLOW_HOSTNAMES - CONTENT_CACHE_MAX_FILE_SIZE - CONTENT_CACHE_SIZE_TARGET -…

### `grant_extension_workspace (procedure)`

```plsql
procedure grant_extension_workspace(
    p_from_workspace      in varchar2,
    p_to_workspace        in varchar2,
    p_read_access         in boolean  default false,
    p_menu_label          in varchar2 default null );
```

This procedure grants (read) access for a workspace to an extension workspace. Builder extension menu links of the extension workspace will appear in the grantor workspace's extension menu.

**Parameters**

- `p_from_workspace`: Name of workspace granting access.
- `p_to_workspace`: Name of extension workspace.
- `p_read_access`: If `TRUE` (default `FALSE`), the extension workspace has read access to the grantors repository views.
- `p_menu_label`: (Optional) Overwrite the extension menu parent label overwrite. Otherwise shows the name of the extension workspace.

### `is_db_signature_valid (function)`

```plsql
function is_db_signature_valid
    return boolean;
```

The `IS_DB_SIGNATURE_VALID` function returns whether the instance parameter `DB_SIGNATURE` matches the value of the function `DB_SIGNATURE`. If the instance parameter is not set (the default), also return `TRUE`.

### `is_valid_provisioning_email (function)`

```plsql
function is_valid_provisioning_email(
    p_email            in varchar2 )
    return boolean;
```

Check whether the email address used to provision a workspace is valid or used to validate the email address when creating/updating a user

### `purge_archives (procedure)`

```plsql
procedure purge_archives(
    p_workspace        in varchar2 default null,
    p_schema           in varchar2 default null);
```

### `purge_archive_versions (procedure)`

```plsql
procedure purge_archive_versions(
    p_workspace                 in varchar2 default null,
    p_schema                    in varchar2 default null,
    p_max_versions_to_retain    in number);
```

### `remove_application (procedure)`

```plsql
procedure remove_application(
    p_application_id      in number );
```

Removes the application specified from the Oracle APEX instance.

**Parameters**

- `p_application_id`: The ID of the application.

**Example**

```plsql
begin
apex_instance_admin.remove_application(100);
end;
```

### `remove_authorized_url (procedure)`

```plsql
procedure remove_authorized_url(
    p_url                 in varchar2 );
```

### `remove_auto_prov_restrictions (procedure)`

```plsql
procedure remove_auto_prov_restrictions (
    p_block_email_patterns in wwv_flow_t_varchar2 default null );
```

This procedure removes blocking email pattern(s) when an instance has auto-provisioning or self-provisioning enabled for workspaces. If auto/self provisioning is disabled, this procedure has no runtime effect.

**Parameters**

- `p_block_email_patterns`: Add one or more email patterns to be removed from the `apex_auto_prov_email_patterns` table.

### `remove_saved_report (procedure)`

```plsql
procedure remove_saved_report(
    p_application_id      in number,
    p_report_id           in number);
```

The `REMOVE_SAVED_REPORT` procedure removes a specific user's saved interactive report settings for a particular application.

**Parameters**

- `p_application_id`: The ID of the application for which to remove user-saved interactive report information.
- `p_report_id`: The ID of the saved user interactive report to be removed.

**Example**

```plsql
begin
apex_instance_admin.remove_saved_reports(100);
end;
```

### `remove_saved_reports (procedure)`

```plsql
procedure remove_saved_reports(
    p_application_id      in number default null );
```

The `REMOVE_SAVED_REPORTS` procedure removes all user saved interactive report settings for a particular application or for the entire instance.

**Parameters**

- `p_application_id`: The ID of the application for which to remove user-saved interactive report information. If `NULL`, all user-saved interactive reports for the entire instance are removed.

**Example**

```plsql
begin
apex_instance_admin.remove_saved_reports(100);
end;
```

### `remove_schema (procedure)`

```plsql
procedure remove_schema(
    p_workspace           in varchar2,
    p_schema              in varchar2 );
```

Removes a workspace to schema mapping.

**Parameters**

- `p_workspace`: The name of the workspace from which the schema mapping is removed.
- `p_schema`: The schema to remove from the schema to workspace mapping.

**Example**

```plsql
begin
apex_instance_admin.remove_schema('MY_WORKSPACE','FRANK');
end;
```

### `remove_schema_exception (procedure)`

```plsql
procedure remove_schema_exception (
    p_schema    in varchar2,
    p_workspace in varchar2 );
```

This procedure removes an exception that allows the assignment of a restricted schema to a specific workspace.

**Parameters**

- `p_schema`: The schema.
- `p_workspace`: The workspace.

### `remove_schema_exceptions (procedure)`

```plsql
procedure remove_schema_exceptions (
    p_schema    in varchar2 );
```

This procedure removes all exceptions that allow the assignment of a restricted schema to a specific workspace.

**Parameters**

- `p_schema`: The schema.

### `remove_subscription (procedure)`

```plsql
procedure remove_subscription (
    p_subscription_id     in number);
```

This procedure removes a specific interactive report subscription.

**Parameters**

- `p_subscription_id`: The ID of the interactive report subscription to be removed.

**Example**

```plsql
begin
apex_instance_admin.remove_subscription(p_subscription_id => 12345);
end;
```

### `remove_web_entry_point (procedure)`

```plsql
procedure remove_web_entry_point (
    p_name   in varchar2 );
```

Removes a public procedure from the list of objects that can be called via the URL.

**Parameters**

- `p_name`: The procedure name, prefixed by package name and schema, unless a public synonym exists.

### `remove_workspace (procedure)`

```plsql
procedure remove_workspace(
    p_workspace           in varchar2,
    p_drop_users          in varchar2 default 'N',
    p_drop_tablespaces    in varchar2 default 'N' );
```

This procedure removes a workspace from an Oracle APEX instance.

**Parameters**

- `p_workspace`: The name of the workspace to be removed.
- `p_drop_users`: `Y` to drop the database user associated with the workspace. The default is `N`.
- `p_drop_tablespaces`: `Y` to drop the tablespace associated with the database user associated with the workspace. The default is `N`.

**Example**

```plsql
begin
apex_instance_admin.remove_workspace('MY_WORKSPACE','Y','Y');
end;
```

### `remove_workspace_exceptions (procedure)`

```plsql
procedure remove_workspace_exceptions (
    p_workspace    in varchar2 );
```

This procedure removes all exceptions that allow the assignment of restricted schemas to a given workspace.

**Parameters**

- `p_workspace`: The workspace.

### `reserve_workspace_app_ids (procedure)`

```plsql
procedure reserve_workspace_app_ids (
    p_workspace_id in number );
```

This procedure permanently reserves the IDs of database applications in a given workspace. Even if the workspace and its applications get removed, developers can not create other applications with one of these IDs. Note: Together with the parameters `APPLICATION_ID_MIN` and `APPLICATION_ID_MAX`, this procedure can be…

**Parameters**

- `p_workspace_id`: The unique ID of a workspace.

### `restrict_schema (procedure)`

```plsql
procedure restrict_schema (
    p_schema in varchar2 );
```

This procedure revokes the privilege to assign a schema to workspaces.

**Parameters**

- `p_schema`: The schema.

### `revoke_extension_workspace (procedure)`

```plsql
procedure revoke_extension_workspace(
    p_from_workspace      in varchar2,
    p_to_workspace        in varchar2 );
```

This procedure revokes an existing grant from an extension workspace.

**Parameters**

- `p_from_workspace`: Name of workspace granting access.
- `p_to_workspace`: Name of extension workspace.

### `set_log_switch_interval (procedure)`

```plsql
procedure set_log_switch_interval(
   p_log_name              in varchar2,
   p_log_switch_after_days in number );
```

Set the log switch interval for each of the logs maintained by Oracle APEX.

**Parameters**

- `p_log_name`: Specifies the name of the log. Valid values include `ACCESS`, `ACTIVITY`, `AUTOMATION`, `CLICKTHRU`, `DEBUG`, `WEBSERVICE`, and `WEBSOURCESYNC`.
- `p_log_switch_after_days`: This interval must be a positive integer between 1 and 180..

**Example**

```plsql
begin
apex_instance_admin.set_log_switch_interval(
p_log_name              => 'ACTIVITY',
p_log_switch_after_days => 30 );
commit;
end;
```

### `set_parameter (procedure)`

```plsql
procedure set_parameter(
    p_parameter           in varchar2,
    p_value               in varchar2 default 'N',
    p_force               in boolean  default false );
```

Copyright (c) 2007, 2026, Oracle and/or its affiliates. Filename: core/wwv_flow_instance_admin.sql Alias: APEX_INSTANCE_ADMIN The `APEX_INSTANCE_ADMIN` package provides utilities for managing an Oracle APEX runtime environment. Use the `APEX_INSTANCE_ADMIN`…

**Parameters**

- `p_parameter`: Parameter name.
- `p_value`: The instance parameter to be set. See `Available Parameter Values`.
- `p_force`: If `TRUE` (default `FALSE`), accept the value even if it is missing some quality criteria. Basic data type validation (numeric, Y/N, etc) still happens, but APEX will accept more values. Credentials can for example be…

### `set_workspace_consumer_group (procedure)`

```plsql
procedure set_workspace_consumer_group(
    p_workspace           in varchar2,
    p_rm_consumer_group   in varchar2 );
```

This procedure sets a Resource Manager Consumer Group to a workspace.

**Parameters**

- `p_workspace`: This is the name of the workspace for which the resource consumer group is to be set.
- `p_rm_consumer_group`: The parameter `p_rm_consumer_group` is the Oracle Database Resource Manager Consumer Group name. The consumer group does not have to exist at the time this procedure is invoked. But if the Resource Manager Consumer…

### `set_workspace_parameter (procedure)`

```plsql
procedure set_workspace_parameter(
    p_workspace           in varchar2,
    p_parameter           in varchar2,
    p_value               in varchar2 );
```

This procedure sets the designated workspace parameter.

**Parameters**

- `p_workspace`: The name of the workspace to which you are setting the workspace parameter.
- `p_parameter`: The parameter name which overrides the instance parameter value of the same name for this workspace. Parameter names include: - ACCOUNT_LIFETIME_DAYS - AI_IS_ENABLED - ALLOW_HOSTING_EXTENSIONS - ALLOW_HOSTNAMES -…
- `p_value`: The parameter value.

### `truncate_log (procedure)`

```plsql
procedure truncate_log(
    p_log                 in varchar2 );
```

Truncates the log entries specified by the input parameter.

**Parameters**

- `p_log`: This parameter can have one of the following values: - `ACTIVITY` - removes all entries that record page access. - `CLICKS` - removes all entries that record clicks tracked to external sites. - `DEBUG` - removes all…

**Example**

```plsql
begin
apex_instance_admin.truncate_log('ACTIVITY')
end;
```

### `unlock_user (procedure)`

```plsql
procedure unlock_user (
   p_workspace in varchar2,
   p_username  in varchar2,
   p_password  in varchar2 default null );
```

This procedure unlocks an APEX workspace user account and optionally also changes the user's password.

**Parameters**

- `p_workspace`: Workspace of the user.
- `p_username`: Name of the user.
- `p_password`: New password. If not set, only unlock the account.

### `unrestrict_schema (procedure)`

```plsql
procedure unrestrict_schema (
    p_schema in varchar2 );
```

This procedure re-grants the privilege to assign a schema to workspaces, if it has been revoked before.

**Parameters**

- `p_schema`: The schema.

### `validate_email_config (procedure)`

```plsql
procedure validate_email_config;
```

This procedure attempts to establish a connection with the configured SMTP server (SMTP_HOST_ADDRESS, etc). An error is raised if the connection is unsuccessful. This can indicate incorrect SMTP instance parameters, missing Network ACL, or missing SSL…
