# APEX_UTIL routines, part 2

[API index](./apex-util.md) · Source `core/htmldb_util.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_UTIL.html).

### `edit_user (procedure)`

```plsql
procedure edit_user (
     p_user_id                      in number,
     p_user_name                    in varchar2,
     p_first_name                   in varchar2 default null,
     p_last_name                    in varchar2 default null,
     p_web_password                 in varchar2 default null,
     p_new_password                 in varchar2 default null,
     p_email_address                in varchar2 default null,
     p_start_date                   in varchar2 default null,
     p_end_date                     in varchar2 default null,
     p_employee_id                  in varchar2 default null,
     p_allow_access_to_schemas      in varchar2 default null,
     p_person_type                  in varchar2 default null,
     p_default_schema               in varchar2 default null,
     p_default_date_format          in varchar2 default null,
     p_group_ids                    in varchar2 default null,
     p_developer_roles              in varchar2 default null,
     p_description                  in varchar2 default null,
     p_account_expiry               in date     default null,
     p_account_locked               in varchar2 default 'N',
     p_failed_access_attempts       in number   default 0,
     p_change_password_on_first_use in varchar2 default 'Y',
     p_first_password_use_occurred  in varchar2 default 'N' );
```

This procedure enables a user account record to be altered. To execute this procedure, the current user must have administrative privileges in the workspace. ! Edit user information to ! wwv_flow_fnd_user, wwv_flow_fnd_group_users and wwv_flow_developers… Note: Currently, the following parameters are named…

**Parameters**

- `p_user_id`: Numeric primary key of the user account.
- `p_user_name`: Alphanumeric name used for login. See also `SET_USERNAME`.
- `p_first_name`: Informational. See also `SET_FIRST_NAME`.
- `p_last_name`: Informational. See also `SET_LAST_NAME`.
- `p_web_password`: Clear text password. If using this procedure to update the password for the user, values for both `p_web_password` and `p_new_password` must not be null and must be identical.
- `p_new_password`: Clear text password. If using this procedure to update the password for the user, values for both `p_web_password` and `p_new_password` must not be null and must be identical.
- `p_email_address`: Informational. See also `SET_EMAIL`.
- `p_start_date`: Unused.
- `p_end_date`: Unused.
- `p_employee_id`: Unused.
- `p_allow_access_to_schemas`: A list of schemas assigned to the user's workspace to which the user is restricted.
- `p_person_type`: Unused.
- `p_default_schema`: A database schema assigned to the user's workspace, used by default for browsing.
- `p_default_date_format`: Oracle Date format for user, used for now only in SQL Workshop.
- `p_group_ids`: Colon-separated list of numeric group IDs.
- `p_developer_roles`: Colon separated list of developer privileges. The following are acceptable values for this parameter: + `NULL`: Indicates an end user (a user who can only authenticate to developed applications). +…
- `p_description`: Informational.
- `p_account_expiry`: The date on which the account password was last updated. See also `EXPIRE_END_USER_ACCOUNT`, `EXPIRE_WORKSPACE_ACCOUNT`, `UNEXPIRE_END_USER_ACCOUNT`, `UNEXPIRE_WORKSPACE_ACCOUNT`.
- `p_account_locked`: `Y` or `N` indicating if account is locked or unlocked. See also `LOCK_ACCOUNT`, `UNLOCK_ACCOUNT`.
- `p_failed_access_attempts`: Number of consecutive login failures that have occurred.
- `p_change_password_on_first_use`: Setting to force password change on first use `Y` or `N`. See also `CHANGE_PASSWORD_ON_FIRST_USE`.
- `p_first_password_use_occurred`: Indicates whether login with password occurred `Y` or `N`. See also `PASSWORD_FIRST_USE_OCCURRED`.

### `end_user_account_days_left (function)`

```plsql
function end_user_account_days_left(
    p_user_name in varchar2)
    return number;
```

This function returns the number of days remaining before an end user account password expires. This function may be run in a page request context by any authenticated user.

**Parameters**

- `p_user_name`: The user name of the user account.

### `expire_end_user_account (procedure)`

```plsql
procedure expire_end_user_account(
    p_user_name in varchar2 );
```

This procedure expires the login account for use as a workspace end user. Must be run by an authenticated workspace administrator in a page request context.

**Parameters**

- `p_user_name`: The user name of the user account.

### `expire_workspace_account (procedure)`

```plsql
procedure expire_workspace_account (
    p_user_name in varchar2 );
```

This procedure expires developer or workspace administrator login accounts. It must be run by an authenticated workspace administrator in a page request context.

**Parameters**

- `p_user_name`: The user name of the user account.

### `export_users (procedure)`

```plsql
procedure export_users (
    p_export_format in varchar2 default 'UNIX');
```

This procedure produces an export file of the current workspace definition, workspace users, and workspace groups when called from a page. To execute this procedure, the current user must have administrative privilege in the workspace.

**Parameters**

- `p_export_format`: Indicates how rows in the export file are formatted: + Specify 'UNIX' to have the resulting file contain rows delimited by line feeds. + Specify 'DOS' to have the resulting file contain rows delimited by carriage…

### `feedback_enabled (function)`

```plsql
function feedback_enabled
      return boolean;
```

The `FEEDBACK_ENABLED` function returns a boolean value to check if the application feature 'Allow Feedback' is enabled.

**Returns:** True, if 'Allow Feedback' is enabled, false otherwise.

### `fetch_app_item (function)`

```plsql
function fetch_app_item(
    p_item         in varchar2,
    p_app          in number default null,
    p_session      in number default null)
    return varchar2;
```

This function fetches session state for the current or specified application in the current or specified session.

**Parameters**

- `p_item`: The name of an application-level item (not a page item) whose current value is to be fetched.
- `p_app`: The ID of the application that owns the item. (Leave `NULL` for the current application).
- `p_session`: The session ID from which to obtain the value. (Leave `NULL` for the current session).

### `fetch_user (procedure)`

```plsql
procedure fetch_user (
     p_user_id                 in number,
     p_workspace               out varchar2,
     p_user_name               out varchar2,
     p_first_name              out varchar2,
     p_last_name               out varchar2,
     p_web_password            out varchar2,
     p_email_address           out varchar2,
     p_start_date              out varchar2,
     p_end_date                out varchar2,
     p_employee_id             out varchar2,
     p_allow_access_to_schemas out varchar2,
     p_person_type             out varchar2,
     p_default_schema          out varchar2,
     p_groups                  out varchar2,
     p_developer_role          out varchar2,
     p_description             out varchar2 );
```

**Parameters**

- `p_user_id`: Numeric primary key of the user account.
- `p_workspace`: The name of the workspace.
- `p_user_name`: Alphanumeric name used for login. See also `GET_USERNAME`.
- `p_first_name`: Informational. See also `GET_FIRST_NAME`.
- `p_last_name`: Informational. See also `GET_LAST_NAME`.
- `p_web_password`: Obfuscated account password.
- `p_email_address`: Email address. See also `GET_EMAIL`.
- `p_start_date`: Unused.
- `p_end_date`: Unused.
- `p_employee_id`: Unused.
- `p_allow_access_to_schemas`: A list of schemas assigned to the user's workspace to which the user is restricted.
- `p_person_type`: Unused.
- `p_default_schema`: A database schema assigned to the user's workspace, used by default for browsing.
- `p_groups`: A list of groups of which the user is a member. See also `GET_GROUPS_USER_BELONGS_TO` and `CURRENT_USER_IN_GROUP`.
- `p_developer_role`: Colon separated list of developer privileges. The following are acceptable values for this parameter: + `NULL`: Indicates an end user (a user who can only authenticate to developed applications). +…
- `p_description`: Informational.

### `fetch_user (procedure)`

```plsql
procedure fetch_user (
     p_user_id         in number,
     p_user_name       out varchar2,
     p_first_name      out varchar2,
     p_last_name       out varchar2,
     p_email_address   out varchar2,
     p_groups          out varchar2,
     p_developer_role  out varchar2,
     p_description     out varchar2 );
```

**Parameters**

- `p_user_id`: Numeric primary key of the user account.
- `p_user_name`: Alphanumeric name used for login. See also `GET_USERNAME`.
- `p_first_name`: Informational. See also `GET_FIRST_NAME`.
- `p_last_name`: Informational. See also `GET_LAST_NAME`.
- `p_email_address`: Email address. See also `GET_EMAIL`.
- `p_groups`: A list of groups of which the user is a member. See also `GET_GROUPS_USER_BELONGS_TO` and `CURRENT_USER_IN_GROUP`.
- `p_developer_role`: Colon separated list of developer privileges. The following are acceptable values for this parameter: + `NULL`: Indicates an end user (a user who can only authenticate to developed applications). +…
- `p_description`: Informational.

### `fetch_user (procedure)`

```plsql
procedure fetch_user (
     p_user_id                      in number,
     p_workspace                    out varchar2,
     p_user_name                    out varchar2,
     p_first_name                   out varchar2,
     p_last_name                    out varchar2,
     p_web_password                 out varchar2,
     p_email_address                out varchar2,
     p_start_date                   out varchar2,
     p_end_date                     out varchar2,
     p_employee_id                  out varchar2,
     p_allow_access_to_schemas      out varchar2,
     p_person_type                  out varchar2,
     p_default_schema               out varchar2,
     p_groups                       out varchar2,
     p_developer_role               out varchar2,
     p_description                  out varchar2,
     p_account_expiry               out date,
     p_account_locked               out varchar2,
     p_failed_access_attempts       out number,
     p_change_password_on_first_use out varchar2,
     p_first_password_use_occurred  out varchar2 );
```

**Parameters**

- `p_user_id`: Numeric primary key of the user account.
- `p_workspace`: The name of the workspace.
- `p_user_name`: Alphanumeric name used for login. See also `GET_USERNAME`.
- `p_first_name`: Informational. See also `GET_FIRST_NAME`.
- `p_last_name`: Informational. See also `GET_LAST_NAME`.
- `p_web_password`: Obfuscated account password.
- `p_email_address`: Email address. See also `GET_EMAIL`.
- `p_start_date`: Unused.
- `p_end_date`: Unused.
- `p_employee_id`: Unused.
- `p_allow_access_to_schemas`: A list of schemas assigned to the user's workspace to which the user is restricted.
- `p_person_type`: Unused.
- `p_default_schema`: A database schema assigned to the user's workspace, used by default for browsing.
- `p_groups`: A list of groups of which the user is a member. See also `GET_GROUPS_USER_BELONGS_TO` and `CURRENT_USER_IN_GROUP`.
- `p_developer_role`: Colon separated list of developer privileges. The following are acceptable values for this parameter: + `NULL`: Indicates an end user (a user who can only authenticate to developed applications). +…
- `p_description`: Informational.
- `p_account_expiry`: Date account password was last reset. See also `END_USER_ACCOUNT_DAYS_LEFT` and `WORKSPACE_ACCOUNT_DAYS_LEFT`.
- `p_account_locked`: Locked/Unlocked indicator `Y` or `N`. See also `GET_ACCOUNT_LOCKED_STATUS`.
- `p_failed_access_attempts`: Counter for consecutive login failures.
- `p_change_password_on_first_use`: Setting to force password change on first use `Y` or `N`.
- `p_first_password_use_occurred`: Indicates whether login with password occurred `Y` or `N`.

### `filesize_mask (function)`

```plsql
function filesize_mask (
    p_number       in number default null)
    return varchar2;
```

! Used by interactive and classic reports to provide additional format masks Takes a file size in bytes and returns a rounded off size with trailing KB, MB, GB, or TB Provides a more readable file size Use FILESIZE format mask on numeric columns from within…

### `find_security_group_id (function)`

```plsql
function find_security_group_id (
     p_workspace  in varchar2 default null)
     return number;
```

This function returns the numeric security group ID of the named workspace.

**Parameters**

- `p_workspace`: The name of the workspace.

### `find_workspace (function)`

```plsql
function find_workspace (
     p_security_group_id  in varchar2 default null)
     return varchar2;
```

This function returns the workspace name associated with a security group ID.

**Parameters**

- `p_security_group_id`: The security group ID of a workspace.

### `flash2 (procedure)`

```plsql
procedure flash2 (
    p                    in varchar2,
    preloaderLoadingText in varchar2 default null,
    swffile              in varchar2 default null,
    preloaderInitText    in varchar2 default null,
    XMLCallDate          in varchar2 default null );
```

### `get_account_locked_status (function)`

```plsql
function get_account_locked_status (
    p_user_name in varchar2 )
    return boolean;
```

This function returns `TRUE` if the account is locked and `FALSE` if the account is unlocked. It must be run by an authenticated workspace administrator in a page request context.

**Parameters**

- `p_user_name`: The user name of the user account.

### `get_apex_char_id (function)`

```plsql
function get_apex_char_id
    return varchar2;
```

Return the virtual GUID used by APEX to generate component primary keys compressed into alpha numeric format

### `get_apex_id (function)`

```plsql
function get_apex_id
    return number;
```

Return the virtual GUID used by APEX to generate component primary keys

### `get_apex_owner (function)`

```plsql
function get_apex_owner return varchar2;
```

This function returns the name of the schema containing the APEX engine.

**Returns:** The schema name which contains the APEX engine.

### `get_application_status (function), deprecated`

```plsql
function get_application_status(
   p_application_id   in number )
return varchar2;
```

23.1. Use `APEX_APPLICATION_ADMIN.GET_APPLICATION_STATUS` instead. This function returns the current status of the application. Status values include: - `AVAILABLE` - `AVAILABLE_W_EDIT_LINK` -…

**Parameters**

- `p_application_id`: The Application ID.

### `get_attribute (function)`

```plsql
function get_attribute (
   p_username             in varchar2,
   p_attribute_number     in number)
   return varchar2;
```

This function returns the value of one of the attribute values (1 through 10) of a named user in the Oracle APEX accounts table. These are only accessible by using the APIs.

**Parameters**

- `p_username`: User name in the account.
- `p_attribute_number`: Number of attributes in the user record (1 through 10).

### `get_authentication_result (function)`

```plsql
function get_authentication_result
    return number;
```

Use this function to retrieve the authentication result of the current session. Any authenticated user can call this function in a page request context.

### `get_blob (procedure)`

```plsql
procedure get_blob (
    s  in number   default null,
    a  in number   default null,
    c  in number   default null,
    p  in number   default null,
    k1 in varchar2 default null,
    ck in varchar2 default null,
    rt in varchar2 default 'IR',
    k2 in varchar2 default null,
    lm in varchar2 default 'Y'
    );
```

This procedure will download a blob column given proper inputs This get_blob function is designed to be called from APEX reports automatically Classic and Interactive Reports given a format mask will generate a link to this procedure Report that uses "select…

### `get_blob_file (procedure)`

```plsql
procedure get_blob_file(
    s                     in number,
    a                     in number,
    p                     in number,
    d                     in number,
    i                     in number,
    p_pk1                 in varchar2,
    p_ck                  in varchar2,
    p_pk2                 in varchar2 default null,
    p_mimetype            in varchar2 default null,
    p_content_disposition in varchar2 default null,
    p_show_last_mod       in varchar2 default 'Y');
```

Automatically called from APEX form pages Not designed to be called procedurally Calls to this procedure can be generated by calling the apex_util.get_blob_file_src function Page must have item of type FILE (FILE Browse) Page item source must use the…

### `get_blob_file_src (function)`

```plsql
function get_blob_file_src (
    p_item_name in varchar2 default null,
    p_v1        in varchar2 default null,
    p_v2        in varchar2 default null,
    p_content_disposition in varchar2 default null)
    return varchar2;
```

As an alternative to using the built-in methods of providing a download link, you can use the `APEX_UTIL.GET_BLOB_FILE_SRC` function to download a BLOB column content. One advantage of this approach is more specific formatting of the display of the image… Note: If the URL returned by this function is passed to…

**Parameters**

- `p_item_name`: Name of valid application page item that with type `FILE` that contains the source type of the DB column.
- `p_v1`: Value of primary key column.
- `p_v2`: Optional value of second primary key column.
- `p_content_disposition`: Optional content disposition. Valid values are `inline` and `attachment`, all other values are ignored.

### `get_build_option_status (function), deprecated`

```plsql
function get_build_option_status(
    p_application_id   in number,
    p_id               in number )
    return varchar2;
```

23.1. Use `APEX_APPLICATION_ADMIN.GET_BUILD_OPTION_STATUS Function Signature 1` instead. Use this function to get the build option status of a specified application by providing the ID of the…

**Parameters**

- `p_application_id`: The ID of the application that owns the build option under Shared Components.
- `p_id`: The ID of the build option in the application.

### `get_build_option_status (function), deprecated`

```plsql
function get_build_option_status(
    p_application_id    in number,
    p_build_option_name in varchar2 )
    return varchar2;
```

23.1. Use `APEX_APPLICATION_ADMIN.GET_BUILD_OPTION_STATUS@option_name` instead. Use this function to get the build option status of a specified application by providing the name of the application…

**Parameters**

- `p_application_id`: The ID of the application that owns the build option under Shared Components.
- `p_build_option_name`: The ID of the build option in the application.

### `get_current_user_id (function)`

```plsql
function get_current_user_id
   return number;
```

This function returns the numeric identifier for the current user. Note: This function only works with the standard user management system. If you use it in applications with other user repositories, this API will not return useful information.

### `get_default_schema (function)`

```plsql
function get_default_schema
   return varchar2;
```

This function returns the default schema name associated with the current user.

### `get_edition (function)`

```plsql
function get_edition
    return varchar2;
```

This function returns the database edition for the current page view.

### `get_email (function)`

```plsql
function get_email (
   p_username            in varchar2)
   return varchar2;
```

This function returns the email address associated with the named user. Note: This function only works with the standard user management system. If you use it in applications with other user repositories, this API will not return useful information.

**Parameters**

- `p_username`: The user name in the account.

### `get_feedback_follow_up (function)`

```plsql
function get_feedback_follow_up (
    p_feedback_id    in number,
    p_row            in number default 1,
    p_template       in varchar2 default '<br />#CREATED_ON# (#CREATED_BY#) #FOLLOW_UP#')
    return varchar2;
```

Use the `GET_FEEDBACK_FOLLOW_UP` function to retrieve any remaining follow-up associated with a specific feedback.

**Parameters**

- `p_feedback_id`: The unique identifier of the feedback item.
- `p_row`: Identifies which follow-up to retrieve and is ordered by `created_on_desc`.
- `p_template`: The template to use to return the follow-up. Given the `<br/>` in the default template, the function can be used in a loop to return all the follow-up to a feedback.

### `get_file (procedure)`

```plsql
procedure get_file (
    p_file_id   in varchar2,
    p_mime_type in varchar2 default null,
    p_inline    in varchar2 default 'NO');
```

This procedure downloads files from the Oracle APEX file repository. Note: If you invoke this procedure during page processing, ensure that no page branch is invoked under the same condition to avoid interference with the file retrieval. This means that…

**Parameters**

- `p_file_id`: The ID in `APEX_APPLICATION_FILES` of the file to be downloaded. `APEX_APPLICATION_FILES` is a view on all files uploaded to your workspace. ! The parameter value of p_mime_type will always be ignored. The MIME type…
- `p_mime_type`: The mime type of the file to be downloaded. This parameter is desupported!
- `p_inline`: Valid values include `YES` and `NO`. + `YES` to display the file inline in a browser. + `NO` to download the file as attachment.

### `get_file_id (function)`

```plsql
function get_file_id(
    p_name in varchar2)
    return number;
```

This function obtains the primary key of a file in the Oracle APEX file repository. ! This function returns the numeric primary key of the named file in ! wwv_flow_file_objects$.

**Parameters**

- `p_name`: The `NAME` in `APEX_APPLICATION_FILES` of the file to be downloaded. `APEX_APPLICATION_FILES` is a view on all files uploaded to your workspace.

### `get_first_name (function)`

```plsql
function get_first_name (
   p_username            in varchar2)
   return varchar2;
```

This function returns the `FIRST_NAME` field stored in the named user account record. Note: This function only works with the standard user management system. If you use it in applications with other user repositories, this API will not return useful information.

**Parameters**

- `p_username`: The user name in the account.

### `get_global_notification (function), deprecated`

```plsql
function get_global_notification(
   p_application_id   in number )
return varchar2;
```

23.1. Use `APEX_APPLICATION_ADMIN.GET_GLOBAL_NOTIFICATION` instead. This function is used to get the global notification message which is the message displayed in the page #GLOBAL_NOTIFICATION#…

**Parameters**

- `p_application_id`: The Application ID.

### `get_groups_user_belongs_to (function)`

```plsql
function get_groups_user_belongs_to (
   p_username            in varchar2)
   return varchar2;
```

This function returns a comma then a space-separated list of group names to which the named user is a member.

**Parameters**

- `p_username`: Identifies the user name in the account.

### `get_group_id (function)`

```plsql
function get_group_id (
   p_group_name          in varchar2 )
   return number;
```

This function returns the numeric ID of a named user group in the workspace.

**Parameters**

- `p_group_name`: Identifies the name of a user group in the workspace.
