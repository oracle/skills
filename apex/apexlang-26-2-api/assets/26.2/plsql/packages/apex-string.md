# APEX_STRING

Source: `core/wwv_flow_string.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_STRING`.

The `APEX_STRING` package provides utilities for: * VARCHAR2 * CLOB * APEX_T_VARCHAR2 * APEX_T_CLOB * APEX_T_NUMBER

Full package contracts: [APEX_STRING](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_STRING.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `format (function)`

```plsql
function format (
    p_message    in varchar2,
    p0           in varchar2    default null,
    p1           in varchar2    default null,
    p2           in varchar2    default null,
    p3           in varchar2    default null,
    p4           in varchar2    default null,
    p5           in varchar2    default null,
    p6           in varchar2    default null,
    p7           in varchar2    default null,
    p8           in varchar2    default null,
    p9           in varchar2    default null,
    p10          in varchar2    default null,
    p11          in varchar2    default null,
    p12          in varchar2    default null,
    p13          in varchar2    default null,
    p14          in varchar2    default null,
    p15          in varchar2    default null,
    p16          in varchar2    default null,
    p17          in varchar2    default null,
    p18          in varchar2    default null,
    p19          in varchar2    default null,
    p_max_length in pls_integer default 1000,
    p_prefix     in varchar2    default null )
    return varchar2;
```

This function returns a formatted string with substitutions applied.

**Parameters**

- `p_message`: Message string with substitution placeholders. p0 ... p19: Substitution parameters.
- `p_max_length`: If not `NULL` (default is 1000), cap each `p<n>` at `p_max_length` characters.
- `p_prefix`: If set, remove leading white space and the given prefix from each line. This parameter can be used to simplify the formatting of indented multiline text.

**Returns:** Returns `p_message` after replacing each `<n>th` occurrence of `%s` with `p<n>` and each occurrence of `%<n>` with `p<n>`. If `p_max_length` is not `NULL`, `substr(p<n>,1,p_arg_max_length)` is used instead of `p<n>`. Use `%%` in…

### `get_initials (function)`

```plsql
function get_initials (
    p_str  in varchar2,
    p_cnt  in pls_integer default 2 )
    return varchar2;
```

This function gets `N` letter initials from the first `N` words. Words are separated by spaces or other special characters such as: commas (,), dashes (-), and quotes ('). If the input only has one word, returns the first `N` characters of that word.

**Parameters**

- `p_str`: The input string.
- `p_cnt`: The `N` letter initials to get from the first `N` words. The default is 2. Allowed values are 1 to 255.

### `get_searchable_phrases (function)`

```plsql
function get_searchable_phrases (
    p_strings   in wwv_flow_t_varchar2,
    p_max_words in pls_integer default 3,
    p_language  in varchar2    default 'en' )
    return wwv_flow_t_varchar2;
```

This function returns distinct phrases of 1-3 consecutive lower case words in the input string. Stopwords in the given language are ignored and split phrases. Note: This is a PL/SQL only implementation of a very small subset of what Oracle Text provides. Consider using Oracle Text instead, if the features and…

**Parameters**

- `p_strings`: The input string.
- `p_max_words`: Maximum number of words in a phrase. The default is 3.
- `p_language`: The language identifier for stopwords, defaults to "en". Supported values are: "cn", "de", "en", "es", "fr", "it", "ja", "ko", "pt-br".

### `grep (function)`

```plsql
function grep (
    p_table         in wwv_flow_t_varchar2,
    p_pattern       in varchar2,
    p_modifier      in varchar2             default null,
    p_subexpression in varchar2             default '0',
    p_limit         in pls_integer          default null )
    return wwv_flow_t_varchar2;
```

**Parameters**

- `p_table`: The input table.
- `p_pattern`: The regular expression.
- `p_modifier`: The regular expression modifier.
- `p_subexpression`: The subexpression which should be returned. If `NULL`, returns the complete table value. If 0 (the default), returns the matched expression. If > 0, returns the subexpression value. You can also pass a comma separated…
- `p_limit`: Limitation for the number of elements in the return table. If `NULL` (the default), there is no limit.

### `grep (function)`

```plsql
function grep (
    p_str           in varchar2,
    p_pattern       in varchar2,
    p_modifier      in varchar2             default null,
    p_subexpression in varchar2             default '0',
    p_limit         in pls_integer          default null )
    return wwv_flow_t_varchar2;
```

**Parameters**

- `p_str`: The input `VARCHAR2`.
- `p_pattern`: The regular expression.
- `p_modifier`: The regular expression modifier.
- `p_subexpression`: The subexpression which should be returned. If `NULL`, returns the line where a match is found. If 0 (the default), returns the matched expression. If > 0, returns subexpression value. You can also pass a comma…
- `p_limit`: Limitation for the number of elements in the return table. If `NULL` (the default), there is no limit.

### `grep (function)`

```plsql
function grep (
    p_str           in clob,
    p_pattern       in varchar2,
    p_modifier      in varchar2             default null,
    p_subexpression in varchar2             default '0',
    p_limit         in pls_integer          default null )
    return wwv_flow_t_varchar2;
```

**Parameters**

- `p_str`: The input `CLOB`.
- `p_pattern`: The regular expression.
- `p_modifier`: The regular expression modifier.
- `p_subexpression`: The subexpression which should be returned. If `NULL`, returns the line where a match is found. If 0 (the default), returns the matched expression. If > 0, returns subexpression value. You can also pass a comma…
- `p_limit`: Limitation for the number of elements in the return table. If `NULL` (the default), there is no limit.

### `index_of (function)`

```plsql
function index_of (
    p_table in wwv_flow_t_varchar2,
    p_value in varchar2 )
    return number;
```

**Parameters**

- `p_table`: The table.
- `p_value`: Value that is being searched for.

**Returns:** Returns index of the searched value in the table.

### `index_of (function)`

```plsql
function index_of (
    p_table in sys.dbms_sql.varchar2a,
    p_value in varchar2 )
    return number;
```

**Parameters**

- `p_table`: The table.
- `p_value`: Value that is being searched for.

**Returns:** Returns index of the searched value in the table.

### `index_of (function)`

```plsql
function index_of (
    p_table in wwv_flow_t_number,
    p_value in number )
    return number;
```

**Parameters**

- `p_table`: The table.
- `p_value`: Value that is being searched for.

**Returns:** Returns index of the searched value in the table.

### `join (function)`

```plsql
function join (
    p_table in wwv_flow_t_varchar2,
    p_sep   in varchar2             default LF)
    return varchar2;
```

**Parameters**

- `p_table`: The input table.
- `p_sep`: The separator, default is line feed.

### `join (function)`

```plsql
function join (
    p_table in wwv_flow_t_number,
    p_sep   in varchar2 default LF )
    return varchar2;
```

**Parameters**

- `p_table`: The input table.
- `p_sep`: The separator, default is line feed.

### `join_clob (function)`

```plsql
function join_clob (
    p_table in wwv_flow_t_varchar2,
    p_sep   in varchar2             default LF,
    p_dur   in pls_integer          default sys.dbms_lob.call )
    return clob;
```

This function returns the values of the `apex_t_varchar2` input table `p_table` as a concatenated `CLOB`, separated by `p_sep`.

**Parameters**

- `p_table`: The input table.
- `p_sep`: The separator, default is line feed.
- `p_dur`: The duration of the `CLOB`, default `sys.dbms_lob.call`.

### `join_clobs (function)`

```plsql
function join_clobs (
    p_table in wwv_flow_t_clob,
    p_sep   in varchar2             default LF,
    p_dur   in pls_integer          default sys.dbms_lob.call )
    return clob;
```

This function returns the values of the `apex_t_clob` input table `p_table` as a concatenated `CLOB`, separated by `p_sep`.

**Parameters**

- `p_table`: The input table.
- `p_sep`: The separator, default is line feed.
- `p_dur`: The duration of the `CLOB`, default sys.dbms_lob.call.

### `next_chunk (function)`

```plsql
function next_chunk (
    p_str    in            clob,
    p_chunk  out           nocopy varchar2,
    p_offset in out nocopy integer,
    p_amount in            integer default 8191 )
    return boolean;
```

This function reads a fixed-length string from a `CLOB`. This is just a small wrapper around `DBMS_LOB.READ`, but it prevents common errors when incrementing the `offset` and picking the maximum chunk size.

**Parameters**

- `p_str`: The input `CLOB`.
- `p_chunk`: The chunk value (in/out).
- `p_offset`: The position in `p_str`, where the next chunk should be read from (in/out).
- `p_amount`: The amount of characters that should be read (default 8191).

**Returns:** Returns `TRUE` if another chunk could be read. Returns `FALSE` if reading past the end of `p_str`.

### `plist_delete (procedure)`

```plsql
procedure plist_delete (
    p_table in out nocopy wwv_flow_t_varchar2,
    p_key   in varchar2 );
```

This procedure removes the property list key from the table.

**Parameters**

- `p_table`: The input table.
- `p_key`: The input key.

### `plist_exists (function)`

```plsql
function plist_exists (
    p_table in wwv_flow_t_varchar2,
    p_key   in varchar2 )
    return boolean;
```

This function returns whether a key exists in the property list.

**Parameters**

- `p_table`: The input table.
- `p_key`: The input key.

**Returns:** Returns `TRUE` if the key exists in the property list, and `FALSE` if it doesn't.

### `plist_get (function)`

```plsql
function plist_get (
    p_table in wwv_flow_t_varchar2,
    p_key   in varchar2 )
    return varchar2;
```

This function gets property list value for a key.

**Parameters**

- `p_table`: The input table.
- `p_key`: The input key.

### `plist_get_key (function)`

```plsql
function plist_get_key (
    p_table in wwv_flow_t_varchar2,
    p_value in varchar2 )
    return varchar2;
```

This function gets the first property list key that maps to a given value.

**Parameters**

- `p_table`: The input table.
- `p_value`: The input value.

**Returns:** Returns `NULL` if the value can not be found.

### `plist_push (procedure)`

```plsql
procedure plist_push (
    p_table in out nocopy wwv_flow_t_varchar2,
    p_key   in varchar2,
    p_value in varchar2 );
```

This procedure appends key/value to the property list, without looking for duplicates.

**Parameters**

- `p_table`: The input table.
- `p_key`: The input key.
- `p_value`: The input value.

### `plist_put (procedure)`

```plsql
procedure plist_put (
    p_table in out nocopy wwv_flow_t_varchar2,
    p_key   in varchar2,
    p_value in varchar2 );
```

This procedure inserts or updates property list value for key.

**Parameters**

- `p_table`: The input table.
- `p_key`: The input key.
- `p_value`: The input value.

### `plist_to_json_clob (function)`

```plsql
function plist_to_json_clob (
    p_plist in wwv_flow_t_varchar2 )
    return clob;
```

This function converts an `apex_t_varchar2` record to a `sys.json_object_t` object type and stringifies it. Elements with odd numbers will be the attributes' names. Elements with even numbers will be the attributes' values.

**Parameters**

- `p_plist`: The table.

**Returns:** Reruns a `CLOB` containing a `JSON` object with keys and values of the given `p_plist`.

### `push (procedure)`

```plsql
procedure push (
    p_table in out nocopy wwv_flow_t_varchar2,
    p_value in            varchar2 );
```

**Parameters**

- `p_table`: The table.
- `p_value`: The value to be added.

### `push (procedure)`

```plsql
procedure push (
    p_table in out nocopy wwv_flow_t_clob,
    p_value in            clob );
```

**Parameters**

- `p_table`: The table.
- `p_value`: The value to be added.

### `push (procedure)`

```plsql
procedure push (
    p_table in out nocopy wwv_flow_t_number,
    p_value in number );
```

**Parameters**

- `p_table`: The table.
- `p_value`: The value to be added.

### `push (procedure)`

```plsql
procedure push (
    p_table  in out nocopy wwv_flow_t_varchar2,
    p_values in            wwv_flow_t_varchar2 );
```

**Parameters**

- `p_table`: The table.
- `p_values`: Values that should be added to `p_table`.

### `push (procedure)`

```plsql
procedure push (
    p_table       in out nocopy wwv_flow_t_varchar2,
    p_values      in            wwv_flow_t_number,
    p_format_mask in            varchar2             default null );
```

**Parameters**

- `p_table`: The table.
- `p_values`: Values that should be added to `p_table`.
- `p_format_mask`: Format mask to use when converting numbers to strings.

### `push (procedure)`

```plsql
procedure push (
    p_table  in out nocopy wwv_flow_t_clob,
    p_values in            wwv_flow_t_clob );
```

**Parameters**

- `p_table`: The table.
- `p_values`: Values that should be added to `p_table`.

### `push (procedure)`

```plsql
procedure push (
    p_table  in out nocopy wwv_flow_t_varchar2,
    p_values in            sys.dbms_sql.varchar2a );
```

**Parameters**

- `p_table`: The table.
- `p_values`: Values that should be added to `p_table`.

### `reverse (function)`

```plsql
function reverse(
    p_table in wwv_flow_t_varchar2 )
    return wwv_flow_t_varchar2;
```

This function reverses elements of a table

**Parameters**

- `p_table`: The table.

### `reverse (function)`

```plsql
function reverse(
    p_table in wwv_flow_t_number )
    return wwv_flow_t_number;
```

**Parameters**

- `p_table`: The table.

### `reverse (function)`

```plsql
function reverse(
    p_table in wwv_flow_t_clob )
    return wwv_flow_t_clob;
```

**Parameters**

- `p_table`: The table.

### `shuffle (procedure)`

```plsql
procedure shuffle (
    p_table         in out nocopy wwv_flow_t_varchar2 );
```

This procedure randomly reorders the values of the input table.

**Parameters**

- `p_table`: The input table, which will be modified by the procedure.

### `shuffle (function)`

```plsql
function shuffle (
    p_table         in wwv_flow_t_varchar2 )
    return wwv_flow_t_varchar2;
```

This function returns the input table values, reordered.

**Parameters**

- `p_table`: The input table.

### `split (function)`

```plsql
function split (
    p_str   in varchar2,
    p_sep   in varchar2    default LF,
    p_limit in pls_integer default null )
    return wwv_flow_t_varchar2;
```

**Parameters**

- `p_str`: The input string.
- `p_sep`: The separator. If `NULL`, split after each character. If a single character, split at this character. If more than one character, split at regular expression (max 512 characters). The default is to split at line feed.
- `p_limit`: Maximum number of splits, ignored if `NULL`. If smaller than the total possible number of splits, the last table element contains the rest.

### `split (function)`

```plsql
function split (
    p_str   in clob,
    p_sep   in varchar2    default LF )
    return wwv_flow_t_varchar2;
```

**Parameters**

- `p_str`: The input `CLOB`.
- `p_sep`: The separator. If `NULL`, split after each character. If a single character, split at this character. If more than one character, split at regular expression (max 512 characters). The default is to split at line feed.

**Returns:** Returns a table of `VARCHAR2`.

### `split_clobs (function)`

```plsql
function split_clobs (
    p_str   in clob,
    p_sep   in varchar2    default LF,
    p_limit in pls_integer default null )
    return wwv_flow_t_clob;
```

This function splits input `CLOB` at separator.

**Parameters**

- `p_str`: The input `CLOB`.
- `p_sep`: The separator. If `NULL`, split after each character. If a single character, split at this character. If more than one character, split at regular expression (max 512 characters). The default is to split at line feed.
- `p_limit`: Maximum number of splits, ignored if `NULL`. If smaller than the total possible number of splits, the last table element contains the rest.

**Returns:** Returns a table of `CLOBs`.

### `split_numbers (function)`

```plsql
function split_numbers (
    p_str   in varchar2,
    p_sep   in varchar2 default LF )
    return wwv_flow_t_number;
```

This function splits input at separator, values must all be numbers.

**Parameters**

- `p_str`: The input `VARCHAR2`.
- `p_sep`: The separator. If `NULL`, split after each character. If a single character, split at this character. If more than one character, split at regular expression (max 512 characters). The default is to split at line feed.

### `string_to_table (function)`

```plsql
function string_to_table (
    p_str   in varchar2,
    p_sep   in varchar2    default ':' )
    return sys.dbms_sql.varchar2a;
```

This function splits input at separator, returning a `vc_arr2`.

**Parameters**

- `p_str`: The input `VARCHAR2`.
- `p_sep`: The separator (no `REGEXP` or split at `CHAR`). Defaults to ':'.

### `table_to_clob (function)`

```plsql
function table_to_clob (
    p_table in sys.dbms_sql.varchar2a,
    p_sep   in varchar2             default LF,
    p_dur   in pls_integer          default sys.dbms_lob.call )
    return clob;
```

This function returns the values of the `apex_application_global.vc_arr2` input table `p_table` as a concatenated `CLOB`, separated by `p_sep`.

**Parameters**

- `p_table`: The input table.
- `p_sep`: The separator, default is line feed.
- `p_dur`: The duration of the `CLOB`, default sys.dbms_lob.call.

### `table_to_string (function)`

```plsql
function table_to_string (
    p_table in sys.dbms_sql.varchar2a,
    p_sep   in varchar2             default ':' )
    return varchar2;
```

This function returns the values of the `apex_application_global.vc_arr2` input table `p_table` as a concatenated `VARCHAR2`, separated by `p_sep`.

**Parameters**

- `p_table`: The input table, assumes no holes and index starts at 1.
- `p_sep`: The separator, default is ':'.
