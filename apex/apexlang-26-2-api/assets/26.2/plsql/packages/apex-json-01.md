# APEX_JSON routines, part 1

[API index](./apex-json.md) · Source `core/wwv_flow_json.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_JSON](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_JSON.html).

### `close_all (procedure)`

```plsql
procedure close_all;
```

This procedure closes all objects and arrays up to the outermost nesting level.

### `close_array (procedure)`

```plsql
procedure close_array;
```

This procedure writes a close square bracket symbol as follows: `]`

### `close_object (procedure)`

```plsql
procedure close_object;
```

This procedure writes a closing curly bracket symbol as follows: `}`

### `does_exist (function)`

```plsql
function does_exist (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_values           in t_values default g_values )
    return boolean;
```

This function determines whether the given path points to an existing value.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.

**Returns:** `TRUE`: Given path points to an existing value. `FALSE`: Given path does not point to an existing value.

### `find_paths_like (function)`

```plsql
function find_paths_like (
    p_return_path      in varchar2,
    p_subpath          in varchar2 default null,
    p_value            in varchar2 default null,
    p_values           in t_values default g_values )
    return wwv_flow_t_varchar2;
```

This function returns paths into `p_values` that match a given pattern.

**Parameters**

- `p_values`: Parsed JSON members. Defaults to `g_values`.
- `p_return_path`: Search pattern for the return path.
- `p_subpath`: Search pattern under `p_return_path` (optional).
- `p_value`: Search pattern for value (optional).

**Returns:** `apex_t_varchar2`: Table of paths that match the pattern. Raises: `VALUE_ERROR`: Raises if `p_values(p_path)` is not an array or an object.

### `flush (procedure)`

```plsql
procedure flush;
```

This procedure flushes pending changes. Note that close procedures automatically flush.

### `free_output (procedure)`

```plsql
procedure free_output;
```

Frees output resources. Call this procedure after process if you are using `INITIALIZE_CLOB_OUTPUT` to write to a temporary CLOB.

**Example**

```plsql
begin
apex_json.initialize_clob_output;
apex_json.open_object;
apex_json.write('hello', 'world');
apex_json.close_object;
dbms_output.put_line(apex_json.get_clob_output);
apex_json.free_output;
end;
```

### `get_boolean (function)`

```plsql
function get_boolean (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_default          in boolean  default null,
    p_values           in t_values default g_values )
    return boolean;
```

This function returns a boolean member value at a given path.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.
- `p_default`: The default value if the member does not exist.

**Returns:** `TRUE`: Value at the given path position. `FALSE`: Value at the given path position. `NULL`: Value at the given path position. Raises: `VALUE_ERROR`: Raises if `p_values(p_path)` is not a `BOOLEAN`.

### `get_clob (function)`

```plsql
function get_clob (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_default          in clob     default null,
    p_values           in t_values default g_values )
    return clob;
```

This function returns a clob member value. It auto-converts `varchar2`, boolean and number values.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.
- `p_default`: The default value if the member does not exist.

**Returns:** `CLOB`: The value at the given path position. Raises: `VALUE_ERROR`: Raises if `p_values(p_path)` is an array or an object.

### `get_clob_output (function)`

```plsql
function get_clob_output(
    p_free in boolean default false )
    return clob;
```

Returns the temporary `CLOB` that you created with `INITIALIZE_CLOB_OUTPUT`.

**Parameters**

- `p_free`: If `TRUE`, frees output resources. Defaults to `FALSE`.

**Example**

```plsql
begin
apex_json.initialize_clob_output;
apex_json.open_object;
apex_json.write('hello', 'world');
apex_json.close_object;
dbms_output.put_line(apex_json.get_clob_output);
apex_json.free_output;
end;
```

### `get_count (function)`

```plsql
function get_count (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_values           in t_values default g_values )
    return number;
```

This function returns the number of array elements or object members.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.

**Returns:** `NUMBER`: The number of array elements or object members, or NULL if the array or object could not be found. Raises: `VALUE_ERROR`: Raises if `p_values(p_path)` is not an array or an object.

### `get_date (function)`

```plsql
function get_date (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_default          in date     default null,
    p_format           in varchar2 default null,
    p_values           in t_values default g_values,
    p_at_time_zone     in varchar2 default null )
   return date;
```

This function returns a date member value.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.
- `p_default`: The default value if the member does not exist.
- `p_format`: The date format mask.
- `p_at_time_zone`: When `NULL` (default), then all time zone information is ignored, otherwise the return date value is converted to the given time zone.

**Returns:** `DATE`: The value at the given path position. Raises: `VALUE_ERROR`: Raises if `p_values(p_path)` is not a date.

### `get_members (function)`

```plsql
function get_members (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_values           in t_values default g_values )
    return wwv_flow_t_varchar2;
```

This function returns ta table of object_member names for an object.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.

**Returns:** A table of object_members of the object, or `NULL` if the object could not be found. Raises: `VALUE_ERROR`: Raises if `p_values(p_path)` is not an array or an object.

### `get_number (function)`

```plsql
function get_number (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_default          in number   default null,
    p_values           in t_values default g_values )
    return number;
```

This function returns a numeric member value.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.
- `p_default`: The default value if the member does not exist.

**Returns:** `NUMBER`: The value at the given path position. Raises: `VALUE_ERROR`: Raises if `p_values(p_path)` is not a number.

### `get_sdo_geometry (function)`

```plsql
function get_sdo_geometry (
    p_path             in varchar2,
    p0                 in varchar2  default null,
    p1                 in varchar2  default null,
    p2                 in varchar2  default null,
    p3                 in varchar2  default null,
    p4                 in varchar2  default null,
    p_srid             in number    default 4326,
    p_values           in t_values  default g_values )
    return mdsys.sdo_geometry;
```

This function returns the SDO_GEOMETRY member value from a GeoJSON member. Supports only two-dimensional geometry objects. Note: This signature is only available if SDO_GEOMETRY (Oracle Locator) is installed in the database.

**Parameters**

- `p_values`: Parsed JSON members. Defaults to`g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.
- `p_srid`: Coordinate system (SRID) to return the SDO_GEOMETRY in.

**Returns:** A geometry value at the given path position. Raises: `VALUE_ERROR`: If `p_values(p_path)` is not a GeoJSON object.

### `get_timestamp (function)`

```plsql
function get_timestamp (
    p_path             in varchar2,
    p0                 in varchar2  default null,
    p1                 in varchar2  default null,
    p2                 in varchar2  default null,
    p3                 in varchar2  default null,
    p4                 in varchar2  default null,
    p_default          in timestamp default null,
    p_format           in varchar2  default null,
    p_values           in t_values  default g_values,
    p_at_time_zone     in varchar2  default null )
    return timestamp;
```

return timestamp member value.

**Returns:** a date value at the given path position Raises: VALUE_ERROR if p_values(p_path) is not a timestamp

### `get_timestamp_ltz (function)`

```plsql
function get_timestamp_ltz (
    p_path             in varchar2,
    p0                 in varchar2  default null,
    p1                 in varchar2  default null,
    p2                 in varchar2  default null,
    p3                 in varchar2  default null,
    p4                 in varchar2  default null,
    p_default          in timestamp with local time zone default null,
    p_format           in varchar2  default c_timestamp_iso8601_ff_tzr,
    p_values           in t_values  default g_values )
    return timestamp with local time zone;
```

return timestamp with local time zone member value.

**Returns:** a date value at the given path position Raises: VALUE_ERROR if p_values(p_path) is not a timestamp

### `get_timestamp_tz (function)`

```plsql
function get_timestamp_tz (
    p_path             in varchar2,
    p0                 in varchar2  default null,
    p1                 in varchar2  default null,
    p2                 in varchar2  default null,
    p3                 in varchar2  default null,
    p4                 in varchar2  default null,
    p_default          in timestamp with time zone default null,
    p_format           in varchar2  default c_timestamp_iso8601_ff_tzr,
    p_values           in t_values  default g_values )
    return timestamp with time zone;
```

return timestamp with time zone member value.

**Returns:** a date value at the given path position Raises: VALUE_ERROR if p_values(p_path) is not a timestamp

### `get_t_number (function)`

```plsql
function get_t_number (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_values           in t_values default g_values )
    return wwv_flow_t_number;
```

This function returns the numeric attributes of an array.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.

**Returns:** Array member values if the referenced `t_value` is an array. An array with just the referenced value if its type can be converted to a number. Raises: `VALUE_ERROR`: On conversion errors.

### `get_t_varchar2 (function)`

```plsql
function get_t_varchar2 (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_values           in t_values default g_values )
    return wwv_flow_t_varchar2;
```

This function returns the varchar2 attributes of an array.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.

**Returns:** Array member values if the referenced `t_value` is an array. An array with just the referenced value, if its type can be converted to a `VARCHAR2`. Raises: `VALUE_ERROR`: On conversion errors.

### `get_value (function)`

```plsql
function get_value (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_values           in t_values default g_values )
    return t_value;
```

This function returns the `t_value` at a path position.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.

**Returns:** `t_value`: The `t_value` at the given path position. The record attributes will be `NULL` if no data was found. Raises: `VALUE_ERROR`: Raises if `p_values(p_path)` is not an array or an object.

### `get_value_kind (function)`

```plsql
function get_value_kind (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_values           in t_values default g_values )
    return t_kind;
```

This function returns the kind of the value at a path position.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.

**Returns:** `t_kind`: The kind of the value at the given path position. Will return `NULL` if no data was found.

### `get_varchar2 (function)`

```plsql
function get_varchar2 (
    p_path             in varchar2,
    p0                 in varchar2 default null,
    p1                 in varchar2 default null,
    p2                 in varchar2 default null,
    p3                 in varchar2 default null,
    p4                 in varchar2 default null,
    p_default          in varchar2 default null,
    p_values           in t_values default g_values )
    return varchar2;
```

This function returns a varchar2 member value. This function converts boolean and number values to varchar2 values.

**Parameters**

- `p_values`: Parsed JSON members. The default is `g_values`.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.
- `p_default`: The default value if the member does not exist.

**Returns:** `VARCHAR2`: This is the value at the given path position. Raises: `VALUE_ERROR`: Raises if `p_values(p_path)` is an array or an object.

### `initialize_clob_output (procedure)`

```plsql
procedure initialize_clob_output (
    p_dur           in pls_integer default sys.dbms_lob.call,
    p_cache         in boolean     default true,
    p_indent        in pls_integer default null,
    p_preserve      in boolean     default false );
```

This procedure initializes the output interface to write to a temporary CLOB. The default is to write to `SYS.HTP`. if using CLOB output, you should call `FREE_OUTPUT` at the end to free the CLOB.

**Parameters**

- `p_dur`: Duration of the temporary `CLOB`. This can be `DBMS_LOB.SESSION` or `DBMS_LOB.CALL` (the default).
- `p_cache`: Specifies if the `LOB` should be read into buffer cache or not.
- `p_indent`: Indent level. Defaults to 2 if debug is turned on, 0 otherwise.
- `p_preserve`: Whether to preserve the currently active output object. After calling `free_output`, subsequent write calls will be executed on the preserved output. Defaults to `FALSE`. If HTP output has already been initialized and…

### `initialize_output (procedure)`

```plsql
procedure initialize_output (
    p_http_header     in boolean     default true,
    p_http_cache      in boolean     default false,
    p_http_cache_etag in varchar2    default null,
    p_indent          in pls_integer default null );
```

This procedure initializes the output interface for the `SYS.HTP` buffer. You only have to call this procedure if you want to modify the Parameters: below. Initially, output is already configured with the defaults mentioned below.

**Parameters**

- `p_http_header`: If `TRUE` (the default), write an "application/json" mime type header.
- `p_http_cache`: This parameter is only relevant if `p_http_header` is `TRUE`. If `TRUE`, writes a Cache-Control header that allows caching of the JSON content with max-age=315360000. If `FALSE` (default), writes Cache-Control:…
- `p_http_cache_etag`: If not `NULL`, writes an etag header. This parameter is only used if `p_http_cache` is true.
- `p_indent`: Indent level. Defaults to 2, if debug is turned on, defaults to 0 otherwise.

### `link (function)`

```plsql
function link (
    p_href       in varchar2,
    p_rel        in varchar2,
    p_templated  in boolean  default null,
    p_media_type in varchar2 default null,
    p_method     in varchar2 default null,
    p_profile    in varchar2 default null )
    return t_link;
```

utility function to create a t_link record

### `open_array (procedure)`

```plsql
procedure open_array (
    p_name        in varchar2 default null );
```

This procedure writes an open square bracket symbol as follows: `[`

**Parameters**

- `p_name`: If not null, write an object attribute name and colon before the opening bracket.

### `open_object (procedure)`

```plsql
procedure open_object (
    p_name        in varchar2 default null );
```

This procedure writes an open curly bracket symbol as follows: `{`

**Parameters**

- `p_name`: If not null, write an object attribute name and colon before the opening brace.

### `parse (procedure)`

```plsql
procedure parse (
    p_values   in out nocopy t_values,
    p_source   in varchar2,
    p_strict   in boolean default true );
```

**Parameters**

- `p_values`: An index by `VARCHAR2` result array which contains the JSON members and values. The default is `g_values`.
- `p_source`: The JSON source.
- `p_strict`: If `TRUE` (default), enforce strict JSON rules.

### `parse (procedure)`

```plsql
procedure parse (
    p_values   in out nocopy t_values,
    p_source   in clob,
    p_strict   in boolean default true );
```

**Parameters**

- `p_values`: An index by `VARCHAR2` result array which contains the JSON members and values. The default is `g_values`.
- `p_source`: The JSON source.
- `p_strict`: If `TRUE` (default), enforce strict JSON rules.

### `parse (procedure)`

```plsql
procedure parse (
    p_values   in out nocopy t_values,
    p_source   in wwv_flow_global.vc_arr2,
    p_strict   in boolean default true );
```

parse a json-formatted varchar2 and put the members into p_values.

### `parse (procedure)`

```plsql
procedure parse (
    p_source   in varchar2,
    p_strict   in boolean default true );
```

**Parameters**

- `p_source`: The JSON source.
- `p_strict`: If `TRUE` (default), enforce strict JSON rules.

### `parse (procedure)`

```plsql
procedure parse (
    p_source   in clob,
    p_strict   in boolean default true );
```

**Parameters**

- `p_source`: The JSON source.
- `p_strict`: If `TRUE` (default), enforce strict JSON rules.

### `parse (procedure)`

```plsql
procedure parse (
    p_source   in wwv_flow_global.vc_arr2,
    p_strict   in boolean default true );
```

parse a json-formatted varchar2 and put the members into the package global g_values. this simplified API works similar to the parse() procedures above, but saves the developer from declaring a local variable for parsed JSON data and passing it to each JSON…
