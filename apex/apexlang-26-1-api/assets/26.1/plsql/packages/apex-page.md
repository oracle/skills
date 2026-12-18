# APEX_PAGE

Source: `core/wwv_flow_page_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_PAGE_API`.

The `APEX_PAGE` package is the public API for handling pages.

Full package contracts: [APEX_PAGE](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_PAGE.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `get_cache_date (function)`

```plsql
function get_cache_date (
   p_application_id in number,
   p_page_id        in number )
   return date;
```

This function returns the date and time a specified application page was cached either for the user issuing the call, or for all users if the page was not set to be cached by user.

**Parameters**

- `p_application_id`: The identification number (ID) of the application.
- `p_page_id`: The page number (ID).

### `get_page_mode (function)`

```plsql
function get_page_mode (
    p_application_id        in number,
    p_page_id               in number)
    return varchar2;
```

This function returns the page mode for a given page.

**Parameters**

- `p_application_id`: ID of the application.
- `p_page_id`: ID of the page.

### `get_ui_type (function), deprecated`

```plsql
function get_ui_type return varchar2;
```

This function returns the user interface (UI) type for which the current page has been designed.

### `get_url (function)`

```plsql
function get_url (
    p_application        in varchar2 default null,
    p_page               in varchar2 default null,
    p_session            in number   default wwv_flow.g_instance,
    p_request            in varchar2 default null,
    p_debug              in varchar2 default null,
    p_clear_cache        in varchar2 default null,
    p_items              in varchar2 default null,
    p_values             in varchar2 default null,
    p_printer_friendly   in varchar2 default null,
    p_trace              in varchar2 default null,
    p_x01                in varchar2 default null,
    p_hash               in varchar2 default null,
    p_triggering_element in varchar2 default 'this',
    p_plain_url          in boolean  default false,
    p_absolute_url       in boolean  default false )
    return varchar2;
```

This function returns an APEX `f?p= URL`. It is sometimes clearer to read a function call than a concatenated URL. See the example below for a comparison. Note: For security reasons, the URL will not contain a checksum if the application specified is located in a different workspace!

**Parameters**

- `p_application`: The application ID or alias. Defaults to the current application.
- `p_page`: Page id or alias. Defaults to the current page.
- `p_session`: Session id. Defaults to the current session id.
- `p_request`: URL request parameter.
- `p_debug`: URL debug parameter. Defaults to the current debug mode.
- `p_clear_cache`: URL clear cache parameter.
- `p_items`: Comma delimited list of item names to set session state.
- `p_values`: Comma separated list of item values to set session state.
- `p_printer_friendly`: URL printer friendly parameter. Defaults to the current request's printer friendly mode.
- `p_trace`: SQL trace parameter.
- `p_x01`: Adds the parameter `&x01=value` to the URL.
- `p_hash`: Adds `#hash-value` at the end of the URL.
- `p_triggering_element`: A jQuery selector (for example, `#my_button` , where `my_button` is the static ID for a button element), to identify which element to use to trigger the dialog. This is required for Modal Dialog support.
- `p_plain_url`: If the page you are calling `APEX_PAGE.GET_URL` from is a modal dialog, specify `p_plain_url` to omit the unnecessary JavaScript code in the generated link. By default, if this function is called from a modal dialog,…
- `p_absolute_url`: If true, always generates an absolute URL. Defaults to `FALSE`, which auto-determines if an absolute URL is needed.

### `is_desktop_ui (function), deprecated`

```plsql
function is_desktop_ui return boolean;
```

This function returns `TRUE` if the current page has been designed for Desktop browsers.

### `is_read_only (function)`

```plsql
function is_read_only return boolean;
```

This function returns `TRUE` if the current page is rendered read only and `FALSE` if it is not.

### `purge_cache (procedure)`

```plsql
procedure purge_cache (
    p_application_id       in number   default wwv_flow.g_flow_id,
    p_page_id              in number   default wwv_flow.g_flow_step_id,
    p_user_name            in varchar2 default null,
    p_current_session_only in boolean  default false );
```

This procedure purges the cache of the specified application, page and optional for the specified user. If the user is not specified, the procedure purges all cached versions of the page.

**Parameters**

- `p_application_id`: The ID of the application. Defaults to the current application.
- `p_page_id`: The ID of the page. Defaults to the current page. If you pass `NULL`, APEX purges the cache on all pages of the application.
- `p_user_name`: Specify a user name if you only want to purge entries that were saved for the given user.
- `p_current_session_only`: Specify `TRUE` if you only want to purge entries that where saved for the current session. Defaults to `FALSE`.
