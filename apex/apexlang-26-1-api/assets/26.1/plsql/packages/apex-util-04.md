# APEX_UTIL routines, part 4

[API index](./apex-util.md) · Source `core/htmldb_util.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_UTIL.html).

### `json_from_array (procedure)`

```plsql
procedure json_from_array (
    p_rows   in number   default null,
    p_cols   in number   default null,
    p_name01 in varchar2 default null,
    p_name02 in varchar2 default null,
    p_name03 in varchar2 default null,
    p_name04 in varchar2 default null,
    p_name05 in varchar2 default null,
    p_name06 in varchar2 default null,
    p_name07 in varchar2 default null,
    p_name08 in varchar2 default null,
    p_name09 in varchar2 default null,
    p_name10 in varchar2 default null,
    p_f01    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_f02    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_f03    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_f04    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_f05    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_f06    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_f07    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_f08    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_f09    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_f10    in wwv_flow_global.vc_arr2 default wwv_flow.empty_vc_arr,
    p_sub    in varchar2 default 'N');
```

### `json_from_items (procedure)`

```plsql
procedure json_from_items(
    p_items      in varchar2 default null,
    p_separator  in varchar2 default ':',
    p_sub        in varchar2 default 'N');
```

### `json_from_sql (procedure)`

```plsql
procedure json_from_sql (
    sqlq             in varchar2 default null,
    p_sub            in varchar2 default 'N',
    p_owner          in varchar2 default null,
    p_optimizer_hint in varchar2 default null );
```

### `json_from_string (procedure)`

```plsql
procedure json_from_string(
    p_items      in varchar2 default null,
    p_separator  in varchar2 default ':',
    p_sub        in varchar2 default 'N');
```

### `keyval_num (function)`

```plsql
function keyval_num
    return number;
```

This function gets the value of the package variable `apex_utilities.g_val_num` set by `APEX_UTIL.SAVEKEY_NUM`.

### `keyval_vc2 (function)`

```plsql
function keyval_vc2
    return varchar2;
```

This function gets the value of the package variable `apex_utilities.g_val_vc2` set by `APEX_UTIL.SAVEKEY_VC2`.

### `lock_account (procedure)`

```plsql
procedure lock_account (
     p_user_name     in varchar2 );
```

This procedure sets a user account status to locked. It must be run by an authenticated workspace administrator in the context of a page request.

**Parameters**

- `p_user_name`: The user name of the user account.

### `minimum_free_application_id (function)`

```plsql
function minimum_free_application_id
    return number;
```

For use from SQL prompt

### `password_first_use_occurred (function)`

```plsql
function password_first_use_occurred(
    p_user_name in varchar2 )
    return boolean;
```

This function returns `TRUE` if the account's password has changed since the account was created, an Oracle APEX administrator performs a password reset operation that results in a new password being emailed to the account holder, or a user has initiated a…

**Parameters**

- `p_user_name`: The user name of the user account.

### `pause (procedure)`

```plsql
procedure pause (
    p_seconds   in number);
```

Pause for number of seconds identified by p_seconds (capped at 120 seconds)

### `prepare_url (function)`

```plsql
function prepare_url(
    p_url                    in varchar2,
    p_url_charset            in varchar2 default null,
    p_checksum_type          in varchar2 default null,
    p_triggering_element     in varchar2 default 'this',
    p_dialog                 in varchar2 default 'null',
    p_plain_url              in boolean  default false )
    return varchar2;
```

The `PREPARE_URL` function serves two purposes: 1. To return an APEX navigation URL with the Session State Protection checksum argument (&cs=) if one is required. For security, the URL will not contain a checksum if the specified application is located in a… Note: Oracle recommends using `APEX_PAGE.GET_URL` instead…

**Parameters**

- `p_url`: An APEX navigation URL with all substitutions, e.g., &ITEM_NAME., resolved.
- `p_url_charset`: The character set name (for example, `UTF-8`) to use when escaping special characters contained within argument values.
- `p_checksum_type`: Null or any of the following values: + `PUBLIC_BOOKMARK` or `1` - Use this when generating links to be used by any user. For example, use this value when generating an email which includes links to an application. +…
- `p_triggering_element`: A jQuery selector (for example, `#my_button` , where `my_button` is the static ID for a button element), to identify which element to use to trigger the dialog. This is required for Modal Dialog support.
- `p_dialog`: TBD
- `p_plain_url`: If the page you are calling `APEX_UTIL.PREPARE_URL` from is a modal dialog, specify `p_plain_url` to omit the unnecessary JavaScript code in the generated link. By default, if this function is called from a modal…

### `prn (procedure)`

```plsql
procedure prn (
    p_clob   in clob,
    p_escape in boolean default true );
```

This procedure prints a given CLOB to the HTP buffer.

**Parameters**

- `p_clob`: The CLOB.
- `p_escape`: If `TRUE` (default), escape special characters, using apex_escape.html.

### `public_check_authorization (function), deprecated`

```plsql
function public_check_authorization (
    p_security_scheme in varchar2)
    return boolean;
```

Use `APEX_AUTHORIZATION.HAS_ACCESS` instead. Given the name of an authorization scheme, this function determines if the current user passes the security check. You can also check for the predefined…

**Parameters**

- `p_security_scheme`: The name of the authorization scheme that determines if the user passes the security check.

### `purge_regions_by_app (procedure), deprecated`

```plsql
procedure purge_regions_by_app (
    p_application in number);
```

This procedure deletes all cached regions for a given application.

**Parameters**

- `p_application`: The identification number (ID) of the application.

### `purge_regions_by_name (procedure), deprecated`

```plsql
procedure purge_regions_by_name (
    p_application  in number,
    p_page         in number,
    p_region_name  in varchar2);
```

Deletes all cached values for a region identified by the application ID, page number and region name.

**Parameters**

- `p_application`: The identification number (ID) of the application.
- `p_page`: The number of the page containing the region to be deleted.
- `p_region_name`: The region name to be deleted.

### `purge_regions_by_page (procedure), deprecated`

```plsql
procedure purge_regions_by_page (
    p_application  in number,
    p_page         in number);
```

This procedure deletes all cached regions by application and page.

**Parameters**

- `p_application`: The identification number (ID) of the application.
- `p_page`: The number of the page containing the regions.

### `redirect_url (procedure)`

```plsql
procedure redirect_url (
    p_url              in varchar2,
    p_reset_htp_buffer in boolean default true );
```

This procedure calls `owa_util.redirect_url` to tell the browser to redirect to a new URL. Afterwards, it automatically calls `apex_application.stop_apex_engine` to end further processing of the Oracle APEX application.

**Parameters**

- `p_url`: The URL the browser requests.
- `p_reset_htp_buffer`: Set to `TRUE` to reset the HTP buffer to make sure the browser understands the redirect to the new URL and is not confused by data that is already written to the HTP buffer. Set to `FALSE` if the application has its…

### `remove_preference (procedure)`

```plsql
procedure remove_preference(
    p_preference   in varchar2 default null,
    p_user         in varchar2 default v('USER'));
```

This procedure removes the preference for the supplied user.

**Parameters**

- `p_preference`: Name of the preference to remove.
- `p_user`: User for whom the preference is defined.

### `remove_sort_preferences (procedure)`

```plsql
procedure remove_sort_preferences (
    p_user         in varchar2 default v('USER'));
```

This procedure removes the user's column heading sorting preference value.

**Parameters**

- `p_user`: Identifies the user for whom sorting preferences are removed.

### `remove_user (procedure)`

```plsql
procedure remove_user (
    p_user_id         in number);
```

**Parameters**

- `p_user_id`: The numeric primary key of the user account record.

### `remove_user (procedure)`

```plsql
procedure remove_user (
    p_user_name       in varchar2 );
```

**Parameters**

- `p_user_name`: The user name of the user account.

### `reply_to_feedback (procedure)`

```plsql
procedure reply_to_feedback (
    p_feedback_id        in number,
    p_type               in number   default null,
    p_status             in number   default null,
    p_tags               in varchar2 default null,
    p_developer_comment  in varchar2 default null,
    p_public_response    in varchar2 default null,
    p_followup           in varchar2 default null );
```

The `REPLY_TO_FEEDBACK` procedure enables you to submit a reply to a feedback.

**Parameters**

- `p_feedback_id`: The ID of feedback.
- `p_type`: The type of feedback (1 is General Comment, 2 is Enhancement Request, 3 is Bug).
- `p_status`: The status of the feedback (0 is No Action, 1 is Acknowledged, 3 is Open and 4 is Closed).
- `p_tags`: Used to categorize feedback, only to be displayed to developers (not in the current feature implementation).
- `p_developer_comment`: Comments not displayed to the users but could be displayed to developers (not in the current feature implementation).
- `p_public_response`: Text that will be displayed to the users.
- `p_followup`: The text of the follow-up. When the 'Feedback' feature is added to an application, it will only use `p_public_response`. It will not support passing data to `p_followup`.

### `reset_authorizations (procedure), deprecated`

```plsql
procedure reset_authorizations;
```

To increase performance, Oracle APEX caches the results of authorization schemes after they have been evaluated. You can use this procedure to undo caching, requiring each authorization scheme be revalidated when it is next encountered during page show or…

**Deprecated:** You should no longer use this feature since it may be removed in future releases. Use `APEX_AUTHORIZATION.RESET_CACHE` instead!

### `reset_pw (procedure)`

```plsql
procedure reset_pw (
    p_user                  in varchar2,
    p_msg                   in varchar2 );
```

This procedure resets the password for a named user and emails it in a message to the email address located for the named account in the current workspace. To execute this procedure, the current user must have administrative privilege in the workspace.

**Parameters**

- `p_user`: The user name of the user account.
- `p_msg`: Message text to be mailed to a user.

### `reset_session_lang (procedure)`

```plsql
procedure reset_session_lang;
```

reset_session_lang will clear the language setting for the current APEX session.

### `reset_session_territory (procedure)`

```plsql
procedure reset_session_territory;
```

reset_session_territory will clear the territory setting for the current APEX session.

### `reset_session_time_zone (procedure)`

```plsql
procedure reset_session_time_zone;
```

reset_session_time_zone will clear the time zone setting for the current APEX session. As well, it will alter the time zone setting of the database session to the database time zone

### `savekey_num (function)`

```plsql
function savekey_num (
    p_val in number )
    return number;
```

This function sets a package variable (`apex_utilities.g_val_num`) so that it can be retrieved using the function `APEX_UTIL.KEYVAL_NUM`.

**Parameters**

- `p_val`: The numeric value to be saved.

### `savekey_vc2 (function)`

```plsql
function savekey_vc2 (
    p_val in varchar2 )
    return varchar2;
```

This function sets a package variable (`apex_utilities.g_val_vc2`) so that it can be retrieved using the function `APEX_UTIL.KEYVAL_VC2`.

**Parameters**

- `p_val`: The VARCHAR2 value to be saved.

### `set_application_status (procedure), deprecated`

```plsql
procedure set_application_status(
   p_application_id       in number,
   p_application_status   in varchar2,
   p_unavailable_value    in varchar2 default null,
   p_restricted_user_list in varchar2 default null );
```

23.1. Use `APEX_APPLICATION_ADMIN.SET_APPLICATION_STATUS` instead. This procedure changes the status of the application.

**Parameters**

- `p_application_id`: The Application ID.
- `p_application_status`: The new status to set the application to. Values include: + `AVAILABLE` - Application is available with no restrictions. + `AVAILABLE_W_EDIT_LINK` - Application is available with no restrictions. Developer Toolbar…
- `p_unavailable_value`: The value used when the application is unavailable. This value has different semantics dependent upon the value for `p_application_status`.
- `p_restricted_user_list`: A comma separated list of users permitted to access the application, when `p_application_status` equals `RESTRICTED_ACCESS`.

### `set_app_build_status (procedure), deprecated`

```plsql
procedure set_app_build_status(
   p_application_id       in number,
   p_build_status         in varchar2 );
```

23.1. Use `APEX_APPLICATION_ADMIN.SET_BUILD_STATUS` instead. This procedure sets the build status of the specified application.

**Parameters**

- `p_application_id`: The Application ID.
- `p_build_status`: New build status to set application to. Values include: - `RUN_AND_BUILD` - The application can be run and can also be edited by developers. - `RUN_ONLY` - The application can be run but cannot be edited by developers.

### `set_attribute (procedure)`

```plsql
procedure set_attribute (
   p_userid               in number,
   p_attribute_number     in number,
   p_attribute_value      in varchar2);
```

This procedure sets the value of one of the attribute values (1 through 10) of a user in the Oracle APEX accounts table.

**Parameters**

- `p_userid`: The numeric ID of the user account.
- `p_attribute_number`: Attribute number in the user record (1 through 10).
- `p_attribute_value`: Value of the attribute located by `p_attribute_number` to be set in the user record.

### `set_authentication_result (procedure)`

```plsql
procedure set_authentication_result(
    p_code in number );
```

This procedure can be called from an application's custom authentication function (that is, credentials verification function). The status passed to this procedure is logged in the Login Access Log.

**Parameters**

- `p_code`: Any numeric value the developer chooses. After this value is set in the session using this procedure, it can be retrieved using the `APEX_UTIL.GET_AUTHENTICATION_RESULT` function.

### `set_blob (function)`

```plsql
function set_blob (
   p_application_id      in varchar2 default null,
   p_page_id             in varchar2 default null,
   p_session_id          in varchar2 default null,
   p_request             in varchar2 default null,
   p_item_id             in varchar2 default null,
   p_file_name           in varchar2 default null,
   p_mime_type           in varchar2 default null,
   p_blob_content        in blob )
   return varchar2;
```

returns file name

### `set_build_option_status (procedure), deprecated`

```plsql
procedure set_build_option_status(
   p_application_id   in number,
   p_id               in number,
   p_build_status     in varchar2 );
```

23.1. Use `APEX_APPLICATION_ADMIN.SET_BUILD_OPTION_STATUS` instead. Use this procedure to change the build option status of a specified application. Note: The build option status will be overwritten when the application is upgraded to a new version. To keep the status set via the API, it is necessary to set the build…

**Parameters**

- `p_application_id`: The ID of the application that owns the build option under Shared Components.
- `p_id`: The ID of the build option in the application.
- `p_build_status`: The new status of the build option. Possible values are `INCLUDE`, `EXCLUDE` (both upper case).

### `set_compatibility_mode (procedure)`

```plsql
procedure set_compatibility_mode (
    p_application_id     in number,
    p_compatibility_mode in varchar2 );
```

set_compatibility_mode will update the compatibility mode setting of the specified application. Valid values for p_compatibility_mode are '4.0' and '4.1'.

### `set_current_theme_style (procedure), deprecated`

```plsql
procedure set_current_theme_style (
    p_theme_number   in number,
    p_theme_style_id in number
    );
```

5.1. Use `APEX_THEME.SET_CURRENT_STYLE` instead.

### `set_custom_auth_status (procedure)`

```plsql
procedure set_custom_auth_status(
    p_status in varchar2 );
```

This procedure can be called from an application's custom authentication function (that is, credentials verification function). The status passed to this procedure is logged in the Login Access Log.

**Parameters**

- `p_status`: Any text the developer chooses to denote the result of the authentication attempt (up to 4000 characters).

### `set_edition (procedure)`

```plsql
procedure set_edition(
    p_edition in varchar2 );
```

This procedure sets the name of the database edition to be used in all application SQL parsed in the current page view or page submission. Note: Support for Edition-Based Redefinition is only available in database version 11.2.0.1 or higher.

**Parameters**

- `p_edition`: The name of the database edition.

### `set_email (procedure)`

```plsql
procedure set_email (
   p_userid              in number,
   p_email               in varchar2);
```

This procedure updates a user account with a new email address. To execute this procedure, the current user must have administrative privileges in the workspace. Note: This procedure only works with the standard user management system. If you use it in applications with other user repositories, this API will not be…

**Parameters**

- `p_userid`: The numeric ID of the user account.
- `p_email`: The email address to be saved in the user account.

### `set_first_name (procedure)`

```plsql
procedure set_first_name (
   p_userid              in number,
   p_first_name          in varchar2);
```

This procedure updates a user account with a new `FIRST_NAME` value. To execute this procedure, the current user must have administrative privileges in the workspace. Note: This procedure only works with the standard user management system. If you use it in applications with other user repositories, this API will not…

**Parameters**

- `p_userid`: The numeric ID of the user account.
- `p_first_name`: The `FIRST_NAME` value to be saved in the user account.

### `set_global_notification (procedure), deprecated`

```plsql
procedure set_global_notification(
   p_application_id               in number,
   p_global_notification_message  in varchar2 );
```

23.1. Use `APEX_APPLICATION_ADMIN.SET_GLOBAL_NOTIFICATION` instead. This procedure is used to set the global notification message which is the message displayed in the page #GLOBAL_NOTIFICATION#…

**Parameters**

- `p_application_id`: The Application ID.
- `p_global_notification_message`: Text string to be used for the global notification message.

### `set_group_group_grants (procedure)`

```plsql
procedure set_group_group_grants (
    p_group_name              in varchar2,
    p_granted_group_names     in wwv_flow_t_varchar2 );
```

This procedure modifies the group grants for a given group.

**Parameters**

- `p_group_name`: The target group name.
- `p_granted_group_names`: The names of groups to grant to `p_group_name`

### `set_group_user_grants (procedure)`

```plsql
procedure set_group_user_grants (
    p_user_name               in varchar2,
    p_granted_group_names     in wwv_flow_t_varchar2 );
```

This procedure modifies the group grants for a given user.

**Parameters**

- `p_user_name`: The target user name.
- `p_granted_group_names`: The names of groups that should to grant to p_user_name.

### `set_last_name (procedure)`

```plsql
procedure set_last_name (
   p_userid              in number,
   p_last_name           in varchar2);
```

This procedure updates a user account with a new `LAST_NAME` value. To execute this procedure, the current user must have administrative privileges in the workspace. Note: This procedure only works with the standard user management system. If you use it in applications with other user repositories, this API will not…

**Parameters**

- `p_userid`: The numeric ID of the user account.
- `p_last_name`: The `LAST_NAME` value to be saved in the user account.

### `set_parsing_schema_for_request (procedure)`

```plsql
procedure set_parsing_schema_for_request (
    p_schema in varchar2 );
```

This procedure changes the parsing user for the current page view to another workspace schema. You can only call this procedure from within the application's Initialization PL/SQL Code.

**Parameters**

- `p_schema`: The new parsing schema.

### `set_preference (procedure)`

```plsql
procedure set_preference (
    p_preference   in varchar2 default null,
    p_value        in varchar2 default null,
    p_user         in varchar2 default null);
```

This procedure sets a preference that persists beyond the user's current session.

**Parameters**

- `p_preference`: Name of the preference (case-sensitive).
- `p_value`: Value of the preference.
- `p_user`: User for whom the preference is being set.

### `set_security_group_id (procedure)`

```plsql
procedure set_security_group_id (
    p_security_group_id  in number );
```

Use this procedure with `apex_util.find_security_group_id` to ease the use of the mail package in batch mode. This procedure is especially useful when a schema is associated with more than one workspace. For example, you might want to create a procedure that…

**Parameters**

- `p_security_group_id`: This is the security group id of the workspace you are working in.

### `set_session_high_contrast_off (procedure)`

```plsql
procedure set_session_high_contrast_off;
```

This procedure switches off the high contrast mode for the current session.

### `set_session_high_contrast_on (procedure)`

```plsql
procedure set_session_high_contrast_on;
```

This procedure switches on the high contrast mode for the current session.

### `set_session_lang (procedure)`

```plsql
procedure set_session_lang(
    p_lang in varchar2 );
```

This procedure sets the language for the current user in the current Oracle APEX session. The language must be a valid IANA language name. Note: This is only relevant when the application language is derived from 'Session'.

**Parameters**

- `p_lang`: This is an IANA language code. Examples include en, de, de-at, zh-cn, and pt-br.

### `set_session_lifetime_seconds (procedure)`

```plsql
procedure set_session_lifetime_seconds(
    p_seconds in number,
    p_scope   in varchar2 default 'SESSION');
```

This procedure sets the current session's 'Maximum Session Length in Seconds' value, overriding the corresponding application attribute. This enables developers to dynamically shorten or lengthen the session life based on criteria determined after the user…

**Parameters**

- `p_seconds`: A positive integer indicating the number of seconds that the session used by the application can exist.
- `p_scope`: This parameter is obsolete. The procedure always sets the lifetime for the whole session.
