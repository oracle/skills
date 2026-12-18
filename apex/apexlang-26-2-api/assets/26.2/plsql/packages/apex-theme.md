# APEX_THEME

Source: `core/wwv_flow_theme_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_THEME_API`.

The `APEX_THEME` package contains utility functions for working with themes and theme styles.

Full package contracts: [APEX_THEME](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_THEME.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `clear_all_users_style (procedure)`

```plsql
procedure clear_all_users_style (
    p_application_id in wwv_flow.g_flow_id%type       default wwv_flow.g_flow_id,
    p_theme_number   in wwv_flow_themes.theme_id%type default wwv_flow.g_flow_theme_id );
```

This procedure clears all theme style user preferences for an application and theme.

**Parameters**

- `p_application_id`: The application id, default is the current application.
- `p_theme_number`: Theme number to clear all theme style user preferences for.

### `clear_user_style (procedure)`

```plsql
procedure clear_user_style (
    p_application_id in wwv_flow.g_flow_id%type       default wwv_flow.g_flow_id,
    p_user           in wwv_flow.g_user%type          default wwv_flow.g_user,
    p_theme_number   in wwv_flow_themes.theme_id%type default wwv_flow.g_flow_theme_id );
```

This procedure clears the theme style user preference for user and application.

**Parameters**

- `p_application_id`: The application id, default is the current application.
- `p_user`: User name to clear the user style preference for.
- `p_theme_number`: Theme number to clear the theme style user preference.

### `disable_user_style (procedure)`

```plsql
procedure disable_user_style (
    p_application_id in wwv_flow.g_flow_id%type       default wwv_flow.g_flow_id,
    p_theme_number   in wwv_flow_themes.theme_id%type default wwv_flow.g_flow_theme_id );
```

This procedure disables theme style selection by end users. End users will not be able to customize the theme style on their own. Note: This only affects the "Customization" link for end users. `APEX_THEME` API calls are independent.

**Parameters**

- `p_application_id`: The application id, default is the current application.
- `p_theme_number`: Number of User Interface's "Current Theme".

### `enable_user_style (procedure)`

```plsql
procedure enable_user_style (
    p_application_id in wwv_flow.g_flow_id%type       default wwv_flow.g_flow_id,
    p_theme_number   in wwv_flow_themes.theme_id%type default wwv_flow.g_flow_theme_id );
```

This procedure enables theme style selection by end users. When enabled, and there is at least one theme style marked as "Public", end users will see a Customize link which allows to choose the theme style. End user theme style selection is enabled or… Note: This only affects the "Customization" link for end users.…

**Parameters**

- `p_application_id`: The application id, default is the current application.
- `p_theme_number`: Number of User Interface's "Current Theme".

### `get_user_style (function)`

```plsql
function get_user_style (
    p_application_id in wwv_flow.g_flow_id%type       default wwv_flow.g_flow_id,
    p_user           in wwv_flow.g_user%type          default wwv_flow.g_user,
    p_theme_number   in wwv_flow_themes.theme_id%type default wwv_flow.g_flow_theme_id )
    return number;
```

This function returns the theme style user preference for the user and application. If no user preference is present, `NULL` is returned.

**Parameters**

- `p_application_id`: The application id, default is the current application.
- `p_user`: The user name to the user style preference.
- `p_theme_number`: The theme number.

**Returns:** Returns the theme style ID which is set as a user preference.

### `set_current_style (procedure)`

```plsql
procedure set_current_style (
    p_application_id in wwv_flow.g_flow_id%type         default wwv_flow.g_flow_id,
    p_theme_number   in wwv_flow_themes.theme_id%type,
    p_id             in wwv_flow_theme_styles.name%type );
```

Copyright (c) 2016, 2025, Oracle and/or its affiliates. Filename: core/wwv_flow_theme_api.sql The `APEX_THEME` package contains utility functions for working with themes and theme styles. This procedure sets current theme style for the current application. Note: This is a persistent change. The "Modify this…

**Parameters**

- `p_application_id`: The application id, default is the current application.
- `p_theme_number`: The theme number for which to set the default style.
- `p_id`: The ID of the theme style to set as a user preference.

### `set_session_style (procedure)`

```plsql
procedure set_session_style (
    p_application_id in wwv_flow.g_flow_id%type         default wwv_flow.g_flow_id,
    p_theme_number   in wwv_flow_themes.theme_id%type   default wwv_flow.g_flow_theme_id,
    p_name           in varchar2 );
```

**Parameters**

- `p_application_id`: The application id, default is the current application.
- `p_theme_number`: The theme number to set the session style for, default is the current theme of the application.
- `p_name`: The theme style Static ID to be used in the session.

### `set_session_style (procedure)`

```plsql
procedure set_session_style (
    p_application_id in wwv_flow.g_flow_id%type       default wwv_flow.g_flow_id,
    p_theme_number   in wwv_flow_themes.theme_id%type default wwv_flow.g_flow_theme_id,
    p_id             in wwv_flow_theme_styles.id%type );
```

**Parameters**

- `p_application_id`: The application id, default is the current application.
- `p_theme_number`: The theme number to set the session style for, default is the current theme of the application.
- `p_id`: The ID of the theme style to be used in the session.

### `set_session_style_css (procedure)`

```plsql
procedure set_session_style_css (
    p_application_id   in wwv_flow.g_flow_id%type                  default wwv_flow.g_flow_id,
    p_theme_number     in wwv_flow_themes.theme_id%type            default wwv_flow.g_flow_theme_id,
    p_css_file_urls    in wwv_flow_theme_styles.css_file_urls%type,
    p_page_css_classes in varchar2                                 default null );
```

This procedure sets the theme style CSS urls dynamically for the current session. Theme style CSS URLs are being directly passed in; a persistent style definition is not needed. This is typically called after successful authentication.

**Parameters**

- `p_application_id`: The application id, default is the current application.
- `p_theme_number`: The theme number to set the session style for, default is the current theme of the application.
- `p_css_file_urls`: The URLs to CSS files with style directives.
- `p_page_css_classes`: Class names which are added to the `PAGE_CSS_CLASSES` placeholder.

### `set_user_style (procedure)`

```plsql
procedure set_user_style (
    p_application_id in wwv_flow.g_flow_id%type       default wwv_flow.g_flow_id,
    p_user           in wwv_flow.g_user%type          default wwv_flow.g_user,
    p_theme_number   in wwv_flow_themes.theme_id%type default wwv_flow.g_flow_theme_id,
    p_id             in wwv_flow_theme_styles.id%type );
```

This procedure sets a theme style user preference for the current user and application. Theme Style User Preferences are automatically picked up and precede any style set with `SET_SESSION_STYLE`.

**Parameters**

- `p_application_id`: The application id, default is the current application. p_user The user name to the user style preference.
- `p_theme_number`: The theme number to set the use style for, default is the current theme of the application. p_id The ID of the theme style to set as a user preference.
