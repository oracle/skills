# APEX_UTIL routines, part 5

[API index](./apex-util.md) · Source `core/htmldb_util.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_UTIL.html).

### `set_session_max_idle_seconds (procedure)`

```plsql
procedure set_session_max_idle_seconds(
    p_seconds  in number,
    p_scope    in varchar2 default 'SESSION');
```

Sets the current application's 'Maximum Session Idle Time in Seconds' value for the current session, overriding the corresponding application attribute. This allows developers to dynamically shorten or lengthen the maximum idle time allowed between page…

**Parameters**

- `p_seconds`: A positive integer indicating the number of seconds allowed between page requests.
- `p_scope`: This parameter is obsolete. The procedure always sets the lifetime for the whole session.

### `set_session_screen_reader_off (procedure)`

```plsql
procedure set_session_screen_reader_off;
```

The `SET_SESSION_SCREEN_READER_OFF`switches off screen reader mode for the current session.

### `set_session_screen_reader_on (procedure)`

```plsql
procedure set_session_screen_reader_on;
```

The `SET_SESSION_SCREEN_READER_ON` procedure puts the current session into screen reader mode.

### `set_session_state (procedure)`

```plsql
procedure set_session_state (
    p_name    in varchar2 default null,
    p_value   in varchar2 default null,
    p_commit  in boolean  default true );
```

Programmatically set session state for a current session. This procedure must be called from Oracle APEX since it requires the Oracle APEX environment.

**Parameters**

- `p_name`: Name of the application-level or page-level item for which you are setting sessions state.
- `p_value`: Value of session state to set.
- `p_commit`: If TRUE (the default), commit after modifying session state. If FALSE or if the existing value in session state equals `p_value`, no commit is issued. This parameter is ignored when the application's 'Session State…

### `set_session_territory (procedure)`

```plsql
procedure set_session_territory(
    p_territory in varchar2 );
```

This procedure sets the territory to be used for the current user in the current Oracle APEX session. The territory name must be a valid Oracle territory.

**Parameters**

- `p_territory`: A valid Oracle territory name. Examples include: `AMERICA`, `UNITED KINGDOM`, `ISRAEL`, `AUSTRIA`, and `UNITED ARAB EMIRATES`.

### `set_session_time_zone (procedure)`

```plsql
procedure set_session_time_zone(
    p_time_zone in varchar2 );
```

This procedure sets the time zone to be used for the current user in the current Oracle APEX session. It will also immediately set the database session time zone to this setting. If the value specified in `p_time_zone` is invalid, then the session time zone…

**Parameters**

- `p_time_zone`: A time zone value in the form of hours and minutes. Examples include: `+09:00`, `04:00`, `-05:00`.

### `set_username (procedure)`

```plsql
procedure set_username (
   p_userid              in number,
   p_username            in varchar2);
```

This procedure updates a user account with a new `USER_NAME` value. To execute this procedure, the current user must have administrative privileges in the workspace.

**Parameters**

- `p_userid`: The numeric ID of the user account.
- `p_username`: The `USER_NAME` value to be saved in the user account.

### `set_workspace (procedure)`

```plsql
procedure set_workspace (
    p_workspace in varchar2 );
```

This procedure sets the current workspace.

**Parameters**

- `p_workspace`: The workspace's short name.

### `show_high_contrast_mode_toggle (procedure)`

```plsql
procedure show_high_contrast_mode_toggle (
    p_on_message  in varchar2 default null,
    p_off_message in varchar2 default null);
```

This procedure displays a link to the current page to turn on or off, toggle, the mode. For example, if you are in standard mode, this procedure displays a link that when clicked switches the high contrast mode on. Note: There are also two translatable system messages that can be overridden at application level to…

**Parameters**

- `p_on_message`: Optional text used for the link to switch to high contrast mode, when you are in standard mode. If this parameter is not passed, the default 'Set High Contrast Mode On' text is displayed.
- `p_off_message`: Optional text used for the link to switch to standard mode, when you are in high contrast mode. If this parameter is not passed, the default 'Set High Contrast Mode Off' text is displayed.

### `show_screen_reader_mode_toggle (procedure)`

```plsql
procedure show_screen_reader_mode_toggle (
    p_on_message  in varchar2 default null,
    p_off_message in varchar2 default null );
```

This procedure displays a link to the current page to turn on or off, toggle, the mode. For example, if you are in standard mode, this procedure displays a link that when clicked switches the screen reader mode on.

**Parameters**

- `p_on_message`: Optional text used for the link to switch to screen reader mode, when you are in standard mode. If this parameter is not passed, the default 'Set Screen Reader Mode On' text is displayed.
- `p_off_message`: Optional text used for the link to switch to standard mode, when you are in screen reader mode. If this parameter is not passed, the default 'Set Screen Reader Mode Off' text is displayed.

### `string_to_table (function), deprecated`

```plsql
function string_to_table (
    p_string    in varchar2,
    p_separator in varchar2 default ':')
    return wwv_flow_global.vc_arr2;
```

Given a string, this function returns a PL/SQL array of type `APEX_APPLICATION_GLOBAL.VC_ARR2`. This array is a `VARCHAR2(32767)` table.

**Parameters**

- `p_string`: String to be converted into a PL/SQL table of type `APEX_APPLICATION_GLOBAL.VC_ARR2`.
- `p_separator`: String separator. The default is a colon.

**Deprecated:** You should no longer use this feature since it may be removed in future releases. Use `APEX_STRING.STRING_TO_TABLE` instead!

### `strong_password_check (procedure)`

```plsql
procedure strong_password_check(
    p_username                    in  varchar2,
    p_password                    in  varchar2,
    p_old_password                in  varchar2,
    p_workspace_name              in  varchar2,
    p_use_strong_rules            in  boolean,
    p_min_length_err              out boolean,
    p_new_differs_by_err          out boolean,
    p_one_alpha_err               out boolean,
    p_one_numeric_err             out boolean,
    p_one_punctuation_err         out boolean,
    p_one_upper_err               out boolean,
    p_one_lower_err               out boolean,
    p_not_like_username_err       out boolean,
    p_not_like_workspace_name_err out boolean,
    p_not_like_words_err          out boolean,
    p_not_reusable_err            out boolean);
```

This procedure returns Boolean `OUT` values based on whether a proposed password meets the password strength requirements as defined by the Oracle APEX site administrator.

**Parameters**

- `p_username`: The username that identifies the account in the current workspace.
- `p_password`: The password to be checked against the password strength rules.
- `p_old_password`: The current password for the account. Used only to enforce the 'new password must differ from old' rule.
- `p_workspace_name`: The current workspace name, used only to enforce the 'password must not contain workspace name' rule.
- `p_use_strong_rules`: Pass `FALSE` when calling this API.
- `p_min_length_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the minimum length requirement.
- `p_new_differs_by_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the 'new password must differ from old' requirement.
- `p_one_alpha_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the requirement to contain at least one alphabetic character.
- `p_one_numeric_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the requirement to contain at least one numeric character.
- `p_one_punctuation_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the requirement to contain at least one punctuation character.
- `p_one_upper_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the requirement to contain at least one upper-case character.
- `p_one_lower_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the requirement to contain at least one lower-case character.
- `p_not_like_username_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the requirement that it must not contain the username.
- `p_not_like_workspace_name_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the requirement that it must not contain the workspace name.
- `p_not_like_words_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password meets the requirement that it must not contain specified simple words.
- `p_not_reusable_err`: Result returns `TRUE` or `FALSE`, depending upon whether the password can be reused based on password history rules.

### `strong_password_validation (function)`

```plsql
function strong_password_validation(
    p_username         in varchar2,
    p_password         in varchar2,
    p_old_password     in varchar2 default null,
    p_workspace_name   in varchar2,
    p_use_strong_rules in boolean default false)
    return varchar2;
```

This function returns formatted HTML in a VARCHAR2 result based on whether a proposed password meets the password strength requirements as defined by the Oracle APEX site administrator.

**Parameters**

- `p_username`: Username that identifies the account in the current workspace.
- `p_password`: Password to be checked against password strength rules.
- `p_old_password`: Current password for the account. Used only to enforce the "new password must differ from old" rule.
- `p_workspace_name`: Current workspace name, used only to enforce the "password must not contain workspace name" rule.
- `p_use_strong_rules`: Pass `FALSE` when calling this API.

### `submit_feedback (procedure)`

```plsql
procedure submit_feedback (
    p_comment          in varchar2 default null,
    p_type             in number   default 1,
    p_application_id   in varchar2 default null,
    p_page_id          in varchar2 default null,
    p_email            in varchar2 default null,
    p_screen_width     in varchar2 default null,
    p_screen_height    in varchar2 default null,
    p_attribute_01     in varchar2 default null,
    p_attribute_02     in varchar2 default null,
    p_attribute_03     in varchar2 default null,
    p_attribute_04     in varchar2 default null,
    p_attribute_05     in varchar2 default null,
    p_attribute_06     in varchar2 default null,
    p_attribute_07     in varchar2 default null,
    p_attribute_08     in varchar2 default null,
    p_label_01         in varchar2 default null,
    p_label_02         in varchar2 default null,
    p_label_03         in varchar2 default null,
    p_label_04         in varchar2 default null,
    p_label_05         in varchar2 default null,
    p_label_06         in varchar2 default null,
    p_label_07         in varchar2 default null,
    p_label_08         in varchar2 default null,
    p_rating           in number   default null,
    p_attachment_name  in varchar2 default null );
```

The `SUBMIT_FEEDBACK` procedure enables you to write a procedure to submit feedback, rather than using the feedback page generated by Create Page Wizard.

**Parameters**

- `p_comment`: The comment to be submitted.
- `p_type`: The type of feedback (1 is General Comment, 2 is Enhancement Request, 3 is Bug).
- `p_application_id`: The ID of the application related to the feedback.
- `p_page_id`: The ID of the page related to the feedback.
- `p_email`: Email of the user providing the feedback.
- `p_screen_width`: The width of the screen at the time the feedback was provided.
- `p_screen_height`: The height of the screen at the time the feedback was provided. p_attribute_01 ... 08: A custom attribute for collecting feedback. p_label_01 ... 08: The label for the corresponding custom attribute.
- `p_rating`: User experience (3 is Good, 2 is Neutral, 1 is Bad).
- `p_attachment_name`: Bind variable reference to the feedback form's "File Browse" page item.

### `submit_feedback_followup (procedure)`

```plsql
procedure submit_feedback_followup (
    p_feedback_id      in number,
    p_follow_up        in varchar2 default null,
    p_email            in varchar2 default null );
```

The `SUBMIT_FEEDBACK_FOLLOWUP` procedure enables you to submit a follow-up to a feedback.

**Parameters**

- `p_feedback_id`: The ID of feedback that this is a follow-up to.
- `p_follow_up`: The text of the follow-up.
- `p_email`: The email of the user providing the follow-up.

### `table_to_string (function), deprecated`

```plsql
function table_to_string (
    p_table     in wwv_flow_global.vc_arr2,
    p_string    in varchar2 default ':')
    return varchar2;
```

Please use `apex_string.join` and `apex_string.join_clob` instead. Given a a PL/SQL table of type `APEX_APPLICATION_GLOBAL.VC_ARR2`, this function returns a delimited string separated by the…

**Parameters**

- `p_table`: A PL/SQL table that is to be converted into a delimited string.
- `p_string`: The string separator. Default separator is a colon (:).

### `uncompress_int (function)`

```plsql
function uncompress_int (p_str in varchar2)
    return number;
```

Return the number used in compress_int PARAMETERS p_str: alphanumeric character of compressed value

### `unexpire_end_user_account (procedure)`

```plsql
procedure unexpire_end_user_account(
    p_user_name in varchar2 );
```

This procedure makes expired end users accounts and the associated passwords usable, enabling an end user to log into developed applications.

**Parameters**

- `p_user_name`: The user name of the user account.

### `unexpire_workspace_account (procedure)`

```plsql
procedure unexpire_workspace_account(
    p_user_name in varchar2 );
```

This procedure unexpires developer and workspace administrator accounts and the associated passwords, enabling the developer or administrator to log into a workspace. This procedure must be run by a user having administration privileges in the current…

**Parameters**

- `p_user_name`: The user name of the user account.

### `unlock_account (procedure)`

```plsql
procedure unlock_account(
     p_user_name     in varchar2 );
```

This procedure sets a user account status to unlocked. It must be run by an authenticated workspace administrator in the context of a page request.

**Parameters**

- `p_user_name`: The user name of the user account.

### `url_encode (function), deprecated`

```plsql
function url_encode (
    p_url       in varchar2)
    return varchar2;
```

24.1. Use `UTL_URL.ESCAPE` instead. This function encodes (into HEX) the following special characters in a given string: | Special Characters | After Encoding |…

**Parameters**

- `p_url`: The url to be encoded.

### `user_in_group (function)`

```plsql
function user_in_group (
    p_group_name in varchar2)
    return boolean;
```

Ignore: Obsolete

### `workspace_account_days_left (function)`

```plsql
function workspace_account_days_left(
    p_user_name in varchar2)
    return number;
```

This function returns the number of days remaining before the developer or workspace administrator account password expires. Any authenticated user can run this function in a page request context.

**Parameters**

- `p_user_name`: The user name of the user account.
