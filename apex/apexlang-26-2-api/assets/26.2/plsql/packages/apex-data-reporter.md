# APEX_DATA_REPORTER

Source: `core/modules/data_reporter/wwv_dr_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_DR_API`.

APEX Data Reporter public API.

Full package contracts: [APEX_DATA_REPORTER](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_DATA_REPORTER.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_app_viewer (procedure)`

```plsql
procedure add_app_viewer (
    p_app_id                       in number   default wwv_flow.g_flow_id,
    p_user_name                    in varchar2 default wwv_flow.g_user,
    p_password                     in varchar2 default null,
    p_email_address                in varchar2 default null,
    p_change_password_on_first_use in boolean  default true );
```

This procedure adds the viewer role to the specified user in the application.

**Parameters**

- `p_app_id`: The application ID of the reporting application user can access as a viewer. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user. Can be a new or existing username. Defaults to the current logged in user.
- `p_password`: The case sensitive password. Required only if app uses APEX auth and new username.
- `p_email_address`: Email address of the user. Used for general correspondence and notifications. Required only if app uses APEX auth and new username.
- `p_change_password_on_first_use`: Whether to require password change immediately after the first sign-in. Required only if app uses APEX auth and new username. Defaults to `TRUE`.

### `can_edit_app (function)`

```plsql
function can_edit_app (
    p_app_id         in number   default wwv_flow.g_flow_id,
    p_user_name      in varchar2 default wwv_flow.g_user )
    return boolean;
```

This function returns `TRUE` if the user can edit the app.

**Parameters**

- `p_app_id`: The application ID of the reporting application. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user. Defaults to the current logged in user.

### `can_view_app (function)`

```plsql
function can_view_app (
    p_app_id         in number   default wwv_flow.g_flow_id,
    p_user_name      in varchar2 default wwv_flow.g_user )
    return boolean;
```

This function returns `TRUE` if the user can view the app.

**Parameters**

- `p_app_id`: The application ID of the reporting application. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user. Defaults to the current logged in user.

### `get_report_detail (function)`

```plsql
function get_report_detail (
    p_app_id  in number default wwv_flow.g_flow_id,
    p_page_id in number )
    return t_report;
```

Use this function to get the application page report detail.

**Parameters**

- `p_app_id`: The application ID of the reporting application. Defaults to the current application.
- `p_page_id`: The page ID

### `remove_app_viewer (procedure)`

```plsql
procedure remove_app_viewer (
    p_app_id    in number   default wwv_flow.g_flow_id,
    p_user_name in varchar2 default wwv_flow.g_user );
```

This procedure removes the viewer role from the specified user in the application.

**Parameters**

- `p_app_id`: The application ID of the reporting application. Defaults to the current application.
- `p_user_name`: The case insensitive name of the application user. Defaults to the current logged in user.
