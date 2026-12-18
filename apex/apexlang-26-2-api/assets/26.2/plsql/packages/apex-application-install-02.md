# APEX_APPLICATION_INSTALL routines, part 2

[API index](./apex-application-install.md) · Source `core/wwv_flow_application_install.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_APPLICATION_INSTALL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_APPLICATION_INSTALL.html).

### `set_remote_server (procedure)`

```plsql
procedure set_remote_server(
    p_static_id             in varchar2,
    p_base_url              in varchar2,
    p_https_host            in varchar2 default null,
    p_default_database      in varchar2 default null,
    p_mysql_sql_modes       in varchar2 default null,
    p_ords_timezone         in varchar2 default null,
    p_ai_model_name         in varchar2 default null,
    p_ai_oci_compartment_id in varchar2 default null,
    p_ai_oci_serving_mode   in varchar2 default null,
    p_ai_oci_endpoint_id    in varchar2 default null,
    p_ai_oci_project_id     in varchar2 default null,
    p_ai_http_headers       in clob     default null,
    p_ai_attributes         in clob     default null,
    p_ai_max_tokens         in number   default null );
```

Use this procedure to set the Base URL and the HTTPS Host attributes for remote servers of the imported application. Remote Servers are identified by their Static ID.

**Parameters**

- `p_static_id`: Static ID to reference the remote server object.
- `p_base_url`: New Base URL to use for this remote server object.
- `p_https_host`: New HTTPS Host Property to use for this remote server object. Only relevant when the base URL is https:// and the database version is 12.2 or greater.
- `p_default_database`: default database to use when connecting. Currently only supported for MySQL databases.
- `p_mysql_sql_modes`: SQL modes to use when connecting to a MySQL database.
- `p_ai_model_name`: The AI model to use when requesting a response from a Generative AI Service.
- `p_ai_oci_compartment_id`: Oracle Cloud Infrastructure Compartment ID to use when requesting a response from an OCI Generative AI Service.
- `p_ai_oci_serving_mode`: Oracle Cloud Infrastructure serving mode to use when requesting a response from an OCI Generative AI Service.
- `p_ai_oci_endpoint_id`: Oracle Cloud Infrastructure dedicated Endpoint ID to use when requesting a response from an OCI Generative AI Service.
- `p_ai_oci_project_id`: Oracle Cloud Infrastructure Project ID to use when requesting a response from an OCI Generative AI Service.
- `p_ai_http_headers`: HTTP headers to use when making a request to a Generative AI Service.
- `p_ai_attributes`: Attributes in JSON format to use when making a request to a Generative AI Service.
- `p_ai_max_tokens`: Maximum number of tokens in a rolling 24 hour window APEX is allowed to make to this Generative AI Service

### `set_rest_source_catalog_group (procedure)`

```plsql
procedure set_rest_source_catalog_group (
    p_name in varchar2 );
```

Use this procedure to set the REST Source Catalog group which a new REST Source Catalog should be imported into.

**Parameters**

- `p_name`: The name of the REST Source Catalog Group. That Group must exist in the workspace.

### `set_schema (procedure)`

```plsql
procedure set_schema(
    p_schema in varchar2 );
```

Use this procedure to set the parsing schema (`owner`) of the Oracle APEX application. The database user of this schema must already exist, and this schema name must already be mapped to the workspace used to import the application.

### `set_subscription_mapping (procedure)`

```plsql
procedure set_subscription_mapping(
   p_from_application_id in number,
   p_to_application_id   in number );
```

Use this procedure to update subscriptions from one application to another during the application installation process. You can invoke the procedure multiple times, accommodating scenarios where components are subscribed from various Component Library Apps…

**Parameters**

- `p_from_application_id`: The Application ID of the current subscription source.
- `p_to_application_id`: The Application ID of the new target application to which the subscription will be remapped. This application must exist within the target workspace.

### `set_subscription_mode (procedure)`

```plsql
procedure set_subscription_mode(
    p_mode in  t_subscription_mode );
```

Use this procedure to instruct how subscriptions should be handled during the application installation process. By default, APEX uses `apex_application_install.c_subscription_strict` as subscription mode This default value can be overwritten using instance…

**Parameters**

- `p_mode`: Subscription installation mode, see `t_subscription_mode` constants

**Example**

```plsql
begin
apex_application_install.clear_all;
apex_application_install.set_workspace('TARGET_WORKSPACE');
apex_application_install.set_subscription_mode(
p_mode => apex_application_install.c_subscription_remove );
end;
/
@f500.sql
```

### `set_theme_id (procedure)`

```plsql
procedure set_theme_id (
    p_theme_id in number );
```

Use this function to override the Theme ID attribute for Template Components that are about to be installed.

**Parameters**

- `p_theme_id`: New Theme ID value to install the Template Component.

### `set_workspace (procedure)`

```plsql
procedure set_workspace (
    p_workspace in varchar2 );
```

This function is used to set the workspace ID for the application to be imported.

**Parameters**

- `p_workspace`: The workspace name.

### `set_workspace_id (procedure)`

```plsql
procedure set_workspace_id(
    p_workspace_id in number );
```

Use this function to set the workspace ID for the application to be imported.

**Parameters**

- `p_workspace_id`: The workspace ID.

### `suspend_background_execs (procedure)`

```plsql
procedure suspend_background_execs(
    p_application_id     in number );
```

Suspends background page processing for an application. To be used before upgrade. When background execution is suspended for an application, new executions can be enqueued, but are not executed, until the lock is released. This procedure allows to…

**Parameters**

- `p_application_id`: The application ID.
