# APEX_UTIL routines, part 1

[API index](./apex-util.md) · Source `core/htmldb_util.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_UTIL.html).

### `blob_to_clob (function)`

```plsql
function blob_to_clob(
    p_blob             in blob,
    p_charset          in varchar2 default null,
    p_in_memory        in varchar2 default 'Y',
    p_free_immediately in varchar2 default 'Y' )
    return clob;
```

This function converts a BLOB to a temporary CLOB.

**Parameters**

- `p_blob`: BLOB to be converted to a CLOB.
- `p_charset`: Character set of the BLOB to be converted. If omitted, the database character set is assumed and no character set conversion happens.
- `p_in_memory`: Create the temporary LOB in memory, if `Y` is specified.
- `p_free_immediately`: Clean up the temporary LOB after the top-level call, if `Y` is specified.

**Returns:** The temporary CLOB containing the BLOB contents.

### `cache_get_date_of_page_cache (function), deprecated`

```plsql
function cache_get_date_of_page_cache (
   p_application  in number,
   p_page         in number)
   return date;
```

Use `APEX_PAGE.GET_CACHE_DATE` instead. This function returns the date and time a specified application page was cached either for the user issuing the call, or for all users if the page was not set…

**Parameters**

- `p_application`: The identification number (ID) of the application.
- `p_page`: The page number (ID).

### `cache_get_date_of_region_cache (function), deprecated`

```plsql
function cache_get_date_of_region_cache (
   p_application  in number,
   p_page         in number,
   p_region_name  in varchar2)
   return date;
```

Use `APEX_REGION.GET_CACHE_DATE` instead. This function returns the date and time a specified region was cached either for the user issuing the call, or for all users if the page was not set to be…

**Parameters**

- `p_application`: The identification number (ID) of the application.
- `p_page`: The page number (ID).
- `p_region_name`: The region name.

### `cache_purge_by_application (procedure)`

```plsql
procedure cache_purge_by_application (
   p_application    in number);
```

This procedure purges all cached pages and regions for a given application.

**Parameters**

- `p_application`: The identification number (ID) of the application.

### `cache_purge_by_page (procedure)`

```plsql
procedure cache_purge_by_page (
   p_application  in number,
   p_page         in number,
   p_user_name    in varchar2 default null);
```

This procedure purges the cache for a given application and page. If the page itself is not cached but contains one or more cached regions, then the cache for these is also purged.

**Parameters**

- `p_application`: The identification number (ID) of the application.
- `p_page`: The page number (ID).
- `p_user_name`: The user associated with cached pages and regions. If `p_user_name is supplied`, only that user's cached pages and regions will be purged (only relevant if the cache is set to be by user).

### `cache_purge_stale (procedure)`

```plsql
procedure cache_purge_stale (
   p_application    in number);
```

This procedure deletes all cached pages and regions for the specified application that have passed the defined active time period. When you cache a page or region, you specify an active time period (or Cache Timeout). Once that period has passed, the cache…

**Parameters**

- `p_application`: The identification number (ID) of the application.

### `change_current_user_pw (procedure)`

```plsql
procedure change_current_user_pw (
    p_new_password    in varchar2 );
```

This procedure changes the password of the currently authenticated user, assuming Oracle APEX user accounts are in use.

**Parameters**

- `p_new_password`: The new password value in clear text.

### `change_password_on_first_use (function)`

```plsql
function change_password_on_first_use(
    p_user_name in varchar2 )
    return boolean;
```

This function enables a developer to check whether this property is enabled or disabled for an end user account.

**Parameters**

- `p_user_name`: The user name of the user account.

**Returns:** This function returns `TRUE` if the account password must be changed upon first use (after successful authentication) after the password is initially set and after it is changed on the Administration Service, Edit User page. This function…

### `clear_app_cache (procedure)`

```plsql
procedure clear_app_cache (
    p_app_id    in varchar2 default null);
```

This procedure removes session state for a given application for the current session.

**Parameters**

- `p_app_id`: The ID of the application for which session state is to be cleared for the current session.

### `clear_page_cache (procedure)`

```plsql
procedure clear_page_cache (
    p_page_id in number default null);
```

This procedure removes session state for a given page for the current session. If `p_page_id` is not specified, then the current page will be cleared.

**Parameters**

- `p_page_id`: The ID of the page in the current application for which session state is to be cleared for current session.

### `clear_user_cache (procedure)`

```plsql
procedure clear_user_cache;
```

This procedure removes session state and application system preferences for the current user's session. Run this procedure if you reuse session IDs and want to run `APEX` applications without the benefit of existing session state.

### `clob_to_blob (function)`

```plsql
function clob_to_blob(
    p_clob             in clob,
    p_charset          in varchar2 default null,
    p_include_bom      in varchar2 default 'N',
    p_in_memory        in varchar2 default 'Y',
    p_free_immediately in varchar2 default 'Y' )
    return blob;
```

This function converts a CLOB to a temporary BLOB.

**Parameters**

- `p_clob`: CLOB to convert to a BLOB.
- `p_charset`: Character set to convert the BLOB to. If omitted, no character set conversion happens.
- `p_include_bom`: Prepend the generated BLOB with a BOM.
- `p_in_memory`: Create the temporary LOB in memory, if `Y` is specified.
- `p_free_immediately`: Clean up the temporary LOB after the top-level call, if `Y` is specified.

**Returns:** Temporary BLOB containing the CLOB contents.

### `compress_int (function)`

```plsql
function compress_int (
    p_number in integer)
    return   varchar2;
```

Return a minimum of 4 character alphanumeric compressed value for an integer PARAMETERS p_number: any integer

### `count_click (procedure)`

```plsql
procedure count_click (
    p_url             in varchar2,
    p_cat             in varchar2,
    p_id              in varchar2 default null,
    p_user            in varchar2 default null,
    p_company         in varchar2 default null,
    p_workspace       in varchar2 default null,
    p_referrer_policy in varchar2 default null );
```

This procedure counts clicks from an application built in App Builder to an external site. You can also use the shorthand version, procedure `z`, in place of `APEX_UTIL.COUNT_CLICK`.

**Parameters**

- `p_url`: The URL to redirect to.
- `p_cat`: A category to classify the click.
- `p_id`: (Optional) Secondary ID to associate with the click.
- `p_user`: (Optional) The application user ID.
- `p_company`: This parameter is deprecated but needs to be maintained for backward compatibility.
- `p_workspace`: (Optional) The workspace associated with the application.
- `p_referrer_policy`: The referrer-policy HTTP response header.

### `create_user (procedure)`

```plsql
procedure create_user (
    p_user_id                      in number   default null,
    p_user_name                    in varchar2,
    p_first_name                   in varchar2 default null,
    p_last_name                    in varchar2 default null,
    p_description                  in varchar2 default null,
    p_email_address                in varchar2 default null,
    p_web_password                 in varchar2,
    p_web_password_format          in varchar2 default 'CLEAR_TEXT',
    p_group_ids                    in varchar2 default null,
    p_developer_privs              in varchar2 default null,
    p_default_schema               in varchar2 default null,
    p_default_date_format          in varchar2 default null,
    p_allow_access_to_schemas      in varchar2 default null,
    p_account_expiry               in date     default trunc(sysdate),
    p_account_locked               in varchar2 default 'N',
    p_failed_access_attempts       in number   default 0,
    p_change_password_on_first_use in varchar2 default 'Y',
    p_first_password_use_occurred  in varchar2 default 'N',
    p_attribute_01                 in varchar2 default null,
    p_attribute_02                 in varchar2 default null,
    p_attribute_03                 in varchar2 default null,
    p_attribute_04                 in varchar2 default null,
    p_attribute_05                 in varchar2 default null,
    p_attribute_06                 in varchar2 default null,
    p_attribute_07                 in varchar2 default null,
    p_attribute_08                 in varchar2 default null,
    p_attribute_09                 in varchar2 default null,
    p_attribute_10                 in varchar2 default null,
    p_allow_app_building_yn        in varchar2 default null,
    p_allow_sql_workshop_yn        in varchar2 default null,
    p_allow_websheet_dev_yn        in varchar2 default null,
    p_allow_team_development_yn    in varchar2 default null,
    p_allow_data_reporter_yn       in varchar2 default null );
```

This procedure creates a new account record in the Oracle APEX user accounts table. Use this procedure to programmatically create user accounts for applications that utilize the APEX Accounts authentication scheme. To execute this procedure within the… Note: Currently, the following parameters are named…

**Parameters**

- `p_user_id`: Numeric primary key of user account.
- `p_user_name`: Alphanumeric name used for login.
- `p_first_name`: Informational only.
- `p_last_name`: Informational only.
- `p_description`: Informational only.
- `p_email_address`: The new user's email address.
- `p_web_password`: Password for the new user.
- `p_web_password_format`: If the value you are passing for the `p_web_password` parameter is in clear text format then use `CLEAR_TEXT`, otherwise use `HEX_ENCODED_DIGEST_V2`. ! The range of values also includes HEX_ENCODED_DIGEST, DIGEST.
- `p_group_ids`: Colon separated list of numeric group IDs.
- `p_developer_privs`: Colon separated list of developer privileges. - If `p_developer_privs` is not null, the user is given access to Team Development. - If `p_developer_privs` contains 'ADMIN', the user is given App Builder and SQL…
- `p_default_schema`: A database schema assigned to the user's workspace, used by default for browsing.
- `p_default_date_format`: Oracle Date format for user, used for now only in SQL Workshop.
- `p_allow_access_to_schemas`: Colon-separated list of schemas assigned to the user's workspace to which the user is restricted (leave `NULL` for all).
- `p_account_expiry`: The date the password was last updated, which defaults to today's date on creation.
- `p_account_locked`: `Y` or `N` indicating if account is locked or unlocked.
- `p_failed_access_attempts`: Number of consecutive login failures that have occurred, defaults to 0 on creation.
- `p_change_password_on_first_use`: `Y` or `N` to indicate whether password must be changed on first use, defaults to `Y` on creation.
- `p_first_password_use_occurred`: `Y` or `N` to indicate whether login has occurred since password change, defaults to `N` on creation. p_attribute_01 ... p_attribute_10: These attributes allow you to store arbitrary information about a given user. !…
- `p_allow_app_building_yn`: `Y` or `N` to indicate whether access to App Builder is enabled.
- `p_allow_sql_workshop_yn`: `Y` or `N` to indicate whether access to SQL Workshop is enabled.
- `p_allow_websheet_dev_yn`: `Y` or `N` to indicate whether access to Websheet development is enabled. Obsolete from version 22.1.
- `p_allow_team_development_yn`: `Y` or `N` to indicate whether access to Team Development is enabled.
- `p_allow_data_reporter_yn`: `Y` or `N` to indicate whether access to Data Reporter is enabled.

### `create_user_from_file (procedure)`

```plsql
procedure create_user_from_file (
    p_id in number,
    p_mode      in varchar2 default 'CREATE',
    p_format    in varchar2 default '1',
    p_password  in varchar2 default 'oracle',
    p_app       in varchar2 default null,
    p_appurl    in varchar2 default null,
    p_start    out varchar2,
    p_end      out varchar2,
    p_loaded   out varchar2 );
```

This procedure allows for programmatic and bulk creation of users from a text file. The file must be in one of two formats. FORMAT 1 username,email,PRIV1:PRIV2,password FORMAT 2 username,email,PRIV1:PRIV2 PRIV1:PRIV2 is a colon delimited list of developer…

### `create_user_group (procedure)`

```plsql
procedure create_user_group (
    p_id                      in number    default null,
    p_group_name              in varchar2,
    p_security_group_id       in number    default null,
    p_group_desc              in varchar2  default null );
```

This procedure creates a user group when you are using Oracle APEX authentication. Note: To execute this procedure within the context of an APEX application, the current user must be an APEX workspace administrator and the application must permit modification of the…

**Parameters**

- `p_id`: The primary key of the user group.
- `p_group_name`: The name of the group.
- `p_security_group_id`: Identifies which workspace this user group belongs to. Defaults to the current workspace.
- `p_group_desc`: Text description used as a note to the developer.

### `current_user_in_group (function)`

```plsql
function current_user_in_group (
   p_group_name          in varchar2 )
   return boolean;
```

Given a group name return a boolean true or false if the current application user is part of that group. EXAMPLE if apex_util.current_user_in_group('MY_GROUP') then ...

### `current_user_in_group (function)`

```plsql
function current_user_in_group (
   p_group_id            in number)
   return boolean;
```

Given a group numeric identifier return a boolean true or false if the current application user is part of that group. EXAMPLE if apex_util.current_user_in_group(1234567) then ... The above example assumes that 1234567 is a valid group ID.

### `custom_calendar (procedure), deprecated`

```plsql
procedure custom_calendar(p_date_type_field in varchar2 default null );
```

Use this procedure to change the existing calendar view to Custom Calendar.

**Deprecated:** 24.2

### `delete_feedback (procedure)`

```plsql
procedure delete_feedback (
    p_feedback_id      in number );
```

Use the `DELETE_FEEDBACK` procedure to delete feedback with the specified ID.

**Parameters**

- `p_feedback_id`: The ID of the feedback.

### `delete_feedback_attachment (procedure)`

```plsql
procedure delete_feedback_attachment (
    p_feedback_id      in number );
```

Use the `DELETE_FEEDBACK_ATTACHMENT` procedure to delete the attachment of a feedback with the specified ID.

**Parameters**

- `p_feedback_id`: The ID of the feedback.

### `delete_user_group (procedure)`

```plsql
procedure delete_user_group (
    p_group_id                 in number);
```

**Parameters**

- `p_group_id`: The primary key of the group.

### `delete_user_group (procedure)`

```plsql
procedure delete_user_group (
    p_group_name              in varchar2);
```

**Parameters**

- `p_group_name`: The name of the group.

### `download_print_document (procedure)`

```plsql
procedure download_print_document (
    p_file_name           in varchar,
    p_content_disposition in varchar  default 'attachment',
    p_report_data         in clob,
    p_report_layout       in clob,
    p_report_layout_type  in varchar2 default 'xsl-fo',
    p_document_format     in varchar2 default 'pdf',
    p_print_server        in varchar2 default null
);
```

! Procedure Signature 1 in package. ! Procedure Signature 4 in public documentation.

**Parameters**

- `p_file_name`: Defines the filename of the print document.
- `p_content_disposition`: Specifies whether to download the print document or display inline (`attachment`, `inline`).
- `p_report_data`: XML based report data, must be encoded in UTF-8.
- `p_report_layout`: Report layout in XSL-FO or RTF format.
- `p_report_layout_type`: Defines the report layout type, that is `xsl-fo` or `rtf`.
- `p_document_format`: Defines the document format, that is `pdf`, `rtf`, `xls`, `htm`, or `xml`.
- `p_print_server`: URL of of the print server. If not specified, the print server is derived from preferences.

### `download_print_document (procedure)`

```plsql
procedure download_print_document (
    p_file_name           in varchar,
    p_content_disposition in varchar  default 'attachment',
    p_report_data         in blob,
    p_report_layout       in clob,
    p_report_layout_type  in varchar2 default 'xsl-fo',
    p_document_format     in varchar2 default 'pdf',
    p_print_server        in varchar2 default null
);
```

! Procedure Signature 2 in package. ! Procedure Signature 1 in public documentation.

**Parameters**

- `p_file_name`: Defines the filename of the print document.
- `p_content_disposition`: Specifies whether to download the print document or display inline (`attachment`, `inline`).
- `p_report_data`: XML based report data, must be encoded in UTF-8.
- `p_report_layout`: Report layout in XSL-FO or RTF format.
- `p_report_layout_type`: Defines the report layout type, that is `xsl-fo` or `rtf`.
- `p_document_format`: Defines the document format, that is `pdf`, `rtf`, `xls`, `htm`, or `xml`.
- `p_print_server`: URL of of the print server. If not specified, the print server is derived from preferences.

### `download_print_document (procedure)`

```plsql
procedure download_print_document (
    p_file_name           in varchar,
    p_content_disposition in varchar  default 'attachment',
    p_application_id      in number,
    p_report_query_name   in varchar2,
    p_report_layout_name  in varchar2 default null,
    p_report_layout_type  in varchar2 default 'xsl-fo',
    p_document_format     in varchar2 default 'pdf',
    p_print_server        in varchar2 default null );
```

! Procedure Signature 3 in package. ! Procedure Signature 3 in public documentation.

**Parameters**

- `p_file_name`: Defines the filename of the print document.
- `p_content_disposition`: Specifies whether to download the print document or display inline (`attachment`, `inline`).
- `p_application_id`: Defines the application ID of the report query.
- `p_report_query_name`: Name of the report query (stored under application's Shared Components).
- `p_report_layout_name`: Name of the report layout (stored under application's Shared Components). If `p_report_layout_name` is not specified, the layout associated with report query will be used.
- `p_report_layout_type`: Defines the report layout type, that is `xsl-fo` or `rtf`.
- `p_document_format`: Defines the document format, that is `pdf`, `rtf`, `xls`, `htm`, or `xml`.
- `p_print_server`: URL of of the print server. If not specified, the print server is derived from preferences.

### `download_print_document (procedure)`

```plsql
procedure download_print_document (
    p_file_name           in varchar,
    p_content_disposition in varchar  default 'attachment',
    p_application_id      in number,
    p_report_query_name   in varchar2,
    p_report_layout       in clob,
    p_report_layout_type  in varchar2 default 'xsl-fo',
    p_document_format     in varchar2 default 'pdf',
    p_print_server        in varchar2 default null
);
```

! Procedure Signature 4 in package. ! Procedure Signature 2 in public documentation.

**Parameters**

- `p_file_name`: Defines the filename of the print document.
- `p_content_disposition`: Specifies whether to download the print document or display inline (`attachment`, `inline`).
- `p_application_id`: Defines the application ID of the report query.
- `p_report_query_name`: Name of the report query (stored under application's Shared Components).
- `p_report_layout`: Report layout in XSL-FO or RTF format.
- `p_report_layout_type`: Defines the report layout type, that is `xsl-fo` or `rtf`.
- `p_document_format`: Defines the document format, that is `pdf`, `rtf`, `xls`, `htm`, or `xml`.
- `p_print_server`: URL of of the print server. If not specified, the print server is derived from preferences.
