# APEX_ESCAPE

Source: `core/wwv_flow_escape.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_ESCAPE`.

The `APEX_ESCAPE` package provides functions for escaping special characters in strings to ensure that the data is suitable for further processing.

Full package contracts: [APEX_ESCAPE](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_ESCAPE.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `css_selector (function)`

```plsql
function css_selector (
    p_string in varchar2 )
    return varchar2 deterministic;
```

The `CSS_SELECTOR` function escapes meta-characters in a string used in a CSS selector. See http://api.jquery.com/category/selectors/ for a list of characters.

**Parameters**

- `p_string`: The string to be escaped.

### `csv (function)`

```plsql
function csv (
    p_string     in varchar2,
    p_quote      in boolean default true,
    p_strip_html in boolean default false )
    return varchar2;
```

**Parameters**

- `p_string`: The string to be escaped.
- `p_quote`: If `TRUE` (the default) and `P_STRING` contains special characters, enclose the result with the `P_ENCLOSE_BY` parameter of `SET_CSV_PARAMETERS`.
- `p_strip_html`: If `TRUE` (the default is `FALSE`), remove any HTML tags.

### `csv (function)`

```plsql
function csv (
    p_string     in clob,
    p_quote      in boolean default true,
    p_strip_html in boolean default false )
    return clob;
```

**Parameters**

- `p_string`: The string to be escaped.
- `p_quote`: If `TRUE` (the default) and `P_STRING` contains special characters, enclose the result with the `P_ENCLOSE_BY` parameter of `SET_CSV_PARAMETERS`.
- `p_strip_html`: If `TRUE` (the default is `FALSE`), remove any HTML tags.

### `get_csv_enclosed_by (function)`

```plsql
function get_csv_enclosed_by
    return varchar2;
```

The `GET_CSV_ENCLOSED_BY` function returns the CSV enclosed by character.

### `get_csv_separated_by (function)`

```plsql
function get_csv_separated_by
    return varchar2;
```

The `GET_CSV_SEPARATED_BY` function returns the CSV separated by character.

### `html (function)`

```plsql
function html (
    p_string in varchar2 )
    return varchar2 deterministic;
```

The `HTML` function escapes characters which can change the context in an HTML environment. It is an extended version of the well-known `SYS.HTF.ESCAPE_SC`. The function's result depends on the escaping mode that is defined by using `SET_HTML_ESCAPING_MODE`.…

**Parameters**

- `p_string`: The string text that will be escaped.

### `html_allowlist (function)`

```plsql
function html_allowlist (
   p_html           in varchar2,
   p_allowlist_tags in varchar2 default c_html_allowlist_tags )
   return varchar2 deterministic;
```

The `HTML_ALLOWLIST` function performs HTML escape on all characters in the input text except the specified allowlist tags. This function can be useful if the input text contains simple html markup, but a developer wants to ensure that an attacker cannot use…

**Parameters**

- `p_html`: The text string that is filtered.
- `p_allowlist_tags`: The comma separated list of tags that stays in `P_HTML`. Defaults to `C_HTML_ALLOWLIST_TAGS`.

### `html_allowlist_clob (function)`

```plsql
function html_allowlist_clob (
   p_html           in clob,
   p_allowlist_tags in varchar2 default c_html_allowlist_tags )
   return clob deterministic;
```

The `HTML_ALLOWLIST_CLOB` function performs HTML escape on all characters in the input text except the specified allowlist tags. This function can be useful if the input text contains simple HTML markup, but a developer wants to ensure that an attacker…

**Parameters**

- `p_html`: The text string that is filtered.
- `p_allowlist_tags`: The comma separated list of tags that stays in `P_HTML`. Defaults to `C_HTML_ALLOWLIST_TAGS`.

### `html_attribute (function)`

```plsql
function html_attribute (
    p_string in varchar2 )
    return varchar2 deterministic;
```

Use the `HTML_ATTRIBUTE` function to escape the values of HTML entity attributes. It hex escapes everything that is not alphanumeric or in one of the following characters: `,` `.` `-` `_` .

**Parameters**

- `p_string`: The text string that will be escaped.

### `html_attribute_clob (function)`

```plsql
function html_attribute_clob (
    p_string in clob )
    return clob deterministic;
```

Use the `HTML_ATTRIBUTE_CLOB` function to escape the values of HTML entity attributes. It hex escapes everything that is not alphanumeric or in one of the following characters: `,` `.` `-` `_` .

**Parameters**

- `p_string`: The text string that will be escaped.

### `html_clob (function)`

```plsql
function html_clob (
    p_string in clob )
    return clob deterministic;
```

The `HTML_CLOB` function escapes characters which can change the context in an HTML environment. It is an extended version of the well-known `SYS.HTF.ESCAPE_SC`. The function's result depends on the escaping mode that is defined by using…

**Parameters**

- `p_string`: The string text that will be escaped.

### `html_trunc (function)`

```plsql
function html_trunc (
    p_string in varchar2,
    p_length in number   default 4000 )
    return varchar2 deterministic;
```

**Parameters**

- `p_string`: The text string to be escaped (`VARCHAR2`).
- `p_length`: The number of bytes from `P_STRING` that are escaped. For ASCII characters, a byte is a character. For Unicode characters, a single character can take up to 4 bytes.

### `html_trunc (function)`

```plsql
function html_trunc (
    p_string in clob,
    p_length in number   default 4000 )
    return varchar2 deterministic;
```

**Parameters**

- `p_string`: The text string to be escaped (`CLOB`).
- `p_length`: The number of bytes from `P_STRING` that are escaped. For ASCII characters, a byte is a character. For Unicode characters, a single character can take up to 4 bytes.

### `json (function)`

```plsql
function json (
    p_string  in varchar2 )
    return varchar2;
```

The `JSON` function returns `P_STRING` with all special characters escaped.

**Parameters**

- `p_string`: The string to be escaped.

### `json_clob (function)`

```plsql
function json_clob (
    p_string  in clob )
    return clob;
```

The `JSON_CLOB` function returns `P_STRING` with all special characters escaped.

**Parameters**

- `p_string`: The string to be escaped.

### `js_literal (function)`

```plsql
function js_literal (
    p_string in varchar2,
    p_quote  in varchar2 default '''' )
    return varchar2;
```

The `JS_LITERAL` function escapes and optionally enquotes a javascript string. This function replaces non-immune characters with `\xHH` or `\uHHHH` equivalents. The result can be injected into javascript code, within `<script>` tags or inline…

**Parameters**

- `p_string`: The text string that will be escaped.
- `p_quote`: If not `NULL`, this string will be placed on the left and right of the result. The quotation character must be a single or a double quotation mark.

### `js_literal_clob (function)`

```plsql
function js_literal_clob (
    p_string in clob )
    return clob;
```

The `JS_LITERAL_CLOB` function escapes a javascript string. This function replaces non-immune characters with `\uHHHH` equivalents. The result can be injected into javascript code, within `<script>` tags or inline (`javascript:xxx`), surrounded by quotes.…

**Parameters**

- `p_string`: The text string that will be escaped.

### `ldap_dn (function)`

```plsql
function ldap_dn (
    p_string           in varchar2,
    p_reserved_chars   in varchar2 default c_ldap_dn_reserved_chars,
    p_escape_non_ascii in boolean  default true )
    return varchar2;
```

The `LDAP_DN` function escapes reserved characters in an LDAP distinguished name, according to RFC 4514. The RFC describes `+,;<=>\` as reserved characters (see `P_RESERVED_CHARS`). - These are escaped by a backslash, for example, `"` becomes `\"`. -…

**Parameters**

- `p_string`: The text string that will be escaped.
- `p_reserved_chars`: A list of characters that when found in `P_STRING` are escaped with a backslash.
- `p_escape_non_ascii`: If `TRUE`, characters above ascii 127 in `P_STRING` are escaped with a backslash. This is supported by RFCs 4514 and 2253, but may cause errors with older LDAP servers and Microsoft AD.

### `ldap_search_filter (function)`

```plsql
function ldap_search_filter (
    p_string           in varchar2,
    p_reserved_chars   in varchar2 default c_ldap_search_reserved_chars,
    p_escape_non_ascii in boolean default true )
    return varchar2;
```

The `LDAP_SEARCH_FILTER` function escapes reserved characters in an LDAP search filter, according to RFC 4515. The RFC describes `+,;<=>\` as reserved characters (see `P_RESERVED_CHARS`). - These are escaped by a backslash, for example, `"` becomes `\"`. -…

**Parameters**

- `p_string`: The text string that will be escaped.
- `p_reserved_chars`: A list of characters that when found in `P_STRING` are escaped with a backslash.
- `p_escape_non_ascii`: If `TRUE`, characters above ascii 127 in `P_STRING` are escaped with a backslash. This is supported by RFCs 4514 and 2253, but may cause errors with older LDAP servers and Microsoft AD.

### `noop (function)`

```plsql
function noop (
    p_string in varchar2 )
    return varchar2 deterministic;
```

Public Utility Functions

**Parameters**

- `p_string`: The input text string.

### `noop (function)`

```plsql
function noop (
    p_string in clob )
    return clob deterministic;
```

**Parameters**

- `p_string`: The input text string.

### `regexp (function)`

```plsql
function regexp (
    p_string in varchar2 )
    return varchar2 deterministic;
```

The `REGEXP` function escapes characters that can change the context in a regular expression. It should be used to secure user input. The following list depicts ascii characters that the function escapes with a backslash (`\`): Escape regular expression…

**Parameters**

- `p_string`: The string to be escaped.

### `set_csv_parameters (procedure)`

```plsql
procedure set_csv_parameters (
    p_enclosed_by     in varchar2 default null,
    p_separated_by    in varchar2 default null,
    p_escape_formulas in boolean  default null );
```

The `SET_CSV_PARAMETERS` procedure may be used to set parameters for the `CSV` function.

**Parameters**

- `p_enclosed_by`: The string to enclose CSV values. If `NULL` (the default), fall back to double quote.
- `p_separated_by`: The string to separate CSV values. If `NULL` (the default), determine the separator by checking the NLS decimal separator. If that is `,`, the CSV separator is `;`. Otherwise, it is `,`.
- `p_escape_formulas`: If `TRUE` (the default is `TRUE`, but can be overridden with instance parameter `CSV_DOWNLOAD_ESCAPE_FORMULAS`), escape formula cells by prepending them with a space. Formula cells can start with `=`, `@`, `+` or `-`.…

### `set_html_escaping_mode (procedure)`

```plsql
procedure set_html_escaping_mode (
    p_mode in varchar2 );
```

The `SET_HTML_ESCAPING_MODE` procedure configures HTML escaping mode for HTML escaping functions.

**Parameters**

- `p_mode`: If equal to `B`, then do basic escaping, like `SYS.HTF.ESCAPE_SC`. If equal to `E`, then do extended escaping.

### `striphtml (function)`

```plsql
function striphtml(
    p_string in varchar2)
    return varchar2 deterministic;
```

**Parameters**

- `p_string`: The input text string.

### `striphtml (function)`

```plsql
function striphtml(
    p_string in clob)
    return clob deterministic;
```

**Parameters**

- `p_string`: The input text string.
