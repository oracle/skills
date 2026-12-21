# APEX_JSON routines, part 2

[API index](./apex-json.md) · Source `core/wwv_flow_json.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_JSON](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_JSON.html).

### `stringify (function)`

```plsql
function stringify (
    p_value in varchar2 )
    return varchar2;
```

**Parameters**

- `p_value`: The string to be converted.

**Returns:** `VARCHAR2`: The converted and escaped JSON value.

**Example**

```plsql
select apex_json.stringify('line 1'||chr(10)||'line 2') from dual;
-- Output: '"line 1\nline 2"'
```

### `stringify (function)`

```plsql
function stringify (
    p_value in number )
    return varchar2;
```

**Parameters**

- `p_value`: The number to be converted.

**Returns:** `VARCHAR2`: The converted and escaped JSON value.

**Example**

```plsql
select apex_json.stringify(-1/10) from dual;
```

### `stringify (function)`

```plsql
function stringify (
    p_value          in date,
    p_format         in varchar2 default c_date_iso8601,
    p_from_time_zone in varchar2 default null )
    return varchar2;
```

**Parameters**

- `p_value`: The date value to be converted.
- `p_format`: The date format mask (default `c_date_iso8601`).
- `p_from_time_zone`

**Returns:** `VARCHAR2`: The converted and escaped JSON value.

**Example**

```plsql
select apex_json.stringify(sysdate) from dual;
```

### `stringify (function)`

```plsql
function stringify (
    p_value          in timestamp,
    p_format         in varchar2 default c_timestamp_iso8601_ff,
    p_from_time_zone in varchar2 default null )
    return varchar2;
```

convert p_value to an escaped JSON value

### `stringify (function)`

```plsql
function stringify (
    p_value        in timestamp with local time zone,
    p_format       in varchar2                       default c_timestamp_iso8601_ff_tzr,
    p_at_time_zone in varchar2                       default null )
    return varchar2;
```

convert p_value to an escaped JSON value

### `stringify (function)`

```plsql
function stringify (
    p_value  in timestamp with time zone,
    p_format in varchar2    default c_timestamp_iso8601_ff_tzd )
    return varchar2;
```

convert p_value to an escaped JSON value

### `stringify (function)`

```plsql
function stringify (
    p_value in boolean )
    return varchar2;
```

**Parameters**

- `p_value`: The boolean value to be converted.

**Returns:** `VARCHAR2`: The converted and escaped JSON value.

### `stringify (function)`

```plsql
function stringify (
    p_value in mdsys.sdo_geometry )
    return clob;
```

**Parameters**

- `p_value`: The sdo_geometry value to be converted.

**Returns:** `CLOB`: The GeoJSON value.

### `to_member_name (function)`

```plsql
function to_member_name (
    p_string in varchar2 )
    return varchar2;
```

Convert the given string to a JSON member name, usable for accessing values via the `get_%` functions. Unless member names are simple identifiers (`A-Z`, `0-9`, "_"), they need to be quoted.

**Parameters**

- `p_string`: The raw member name.

**Returns:** A valid member name for `get_%` functions.

### `to_xmltype (function)`

```plsql
function to_xmltype (
    p_source   in varchar2,
    p_strict   in boolean default true )
    return sys.xmltype;
```

**Parameters**

- `p_source`: The JSON source.
- `p_strict`: If `TRUE` (default), enforce strict JSON rules.

**Returns:** An xmltype representation of the JSON data.

### `to_xmltype (function)`

```plsql
function to_xmltype (
    p_source   in clob,
    p_strict   in boolean default true )
    return sys.xmltype;
```

**Parameters**

- `p_source`: The JSON source.
- `p_strict`: If `TRUE` (default), enforce strict JSON rules.

**Returns:** An xmltype representation of the JSON data.

### `to_xmltype (function)`

```plsql
function to_xmltype (
    p_source   in wwv_flow_global.vc_arr2,
    p_strict   in boolean default true )
    return sys.xmltype;
```

### `to_xmltype_sql (function)`

```plsql
function to_xmltype_sql (
    p_source   in varchar2,
    p_strict   in varchar2 default 'Y' )
    return sys.xmltype;
```

**Parameters**

- `p_source`: The JSON source.
- `p_strict`: If `TRUE` (default), enforce strict JSON rules.

**Returns:** An xmltype representation of the JSON data.

### `to_xmltype_sql (function)`

```plsql
function to_xmltype_sql (
    p_source   in clob,
    p_strict   in varchar2 default 'Y' )
    return sys.xmltype;
```

**Parameters**

- `p_source`: The JSON source.
- `p_strict`: If `TRUE` (default), enforce strict JSON rules.

**Returns:** An xmltype representation of the JSON data.

### `write (procedure)`

```plsql
procedure write (
    p_value       in mdsys.sdo_geometry );
```

**Parameters**

- `p_value`: The value to be written.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in mdsys.sdo_geometry,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_value`: The attribute value to be written.
- `p_name`: The attribute name.
- `p_write_null`: If true, write null values. If false (the default), do not write nulls.

**Example**

```plsql
declare
l_sdo_geometry mdsys.sdo_geometry := sdo_geometry( 2001, 4326, sdo_point_type( 10, 50, null ), null, null );
begin
apex_json.open_object; -- {
apex_json.write('a1', 1); -- "a1": 1
apex_json.write('a2', 'two'); -- ,"a2": "two"
apex_json.write('a3', l_sdo_geometry); -- ,"a3": { "type": "Point", "coordinates": [ 10, 50 ] }
apex_json.write('a4', false); -- ,"a4": false
apex_json.close_object; -- }
end;
```

### `write (procedure)`

```plsql
procedure write (
    p_value       in varchar2 );
```

**Parameters**

- `p_value`: The value to be written.

### `write (procedure)`

```plsql
procedure write (
    p_value       in clob );
```

**Parameters**

- `p_value`: The value to be written.

### `write (procedure)`

```plsql
procedure write (
    p_value       in blob );
```

write array attribute of type blob. The value will be Base64-encoded.

### `write (procedure)`

```plsql
procedure write (
    p_value       in number );
```

**Parameters**

- `p_value`: The value to be written.

### `write (procedure)`

```plsql
procedure write (
    p_value       in date,
    p_format      in varchar2    default c_date_iso8601 );
```

**Parameters**

- `p_value`: The value to be written.
- `p_format`: The date format mask (default `c_date_iso8601`).

### `write (procedure)`

```plsql
procedure write (
    p_value       in timestamp,
    p_format      in varchar2    default c_timestamp_iso8601_ff );
```

write array attribute

### `write (procedure)`

```plsql
procedure write (
    p_value       in timestamp with local time zone,
    p_format      in varchar2    default c_timestamp_iso8601_ff_tzr );
```

write array attribute

### `write (procedure)`

```plsql
procedure write (
    p_value       in timestamp with time zone,
    p_format      in varchar2    default c_timestamp_iso8601_ff_tzd );
```

write array attribute

### `write (procedure)`

```plsql
procedure write (
    p_value       in boolean );
```

**Parameters**

- `p_value`: The value to be written.

### `write (procedure)`

```plsql
procedure write (
    p_value       in sys.xmltype );
```

**Parameters**

- `p_value`: The value to be written. The XML is converted to JSON.

### `write (procedure)`

```plsql
procedure write (
    p_cursor      in out nocopy sys_refcursor );
```

**Parameters**

- `p_cursor`: The cursor.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in varchar2,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name.
- `p_value`: The attribute value to be written.
- `p_write_null`: If `TRUE`, write `NULL` values. If `FALSE` (the default), do not write `NULL`s.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in clob,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name.
- `p_value`: The attribute value to be written.
- `p_write_null`: If `TRUE`, write `NULL` values. If `FALSE` (the default), do not write `NULL`s.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in blob,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name.
- `p_value`: The attribute value to be written.
- `p_write_null`: If `TRUE`, write an empty array. If `FALSE` (the default), do not write an empty array.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in number,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name.
- `p_value`: The attribute value to be written.
- `p_write_null`: If `TRUE`, write `NULL` values. If `FALSE` (the default), do not write `NULL`s.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in date,
    p_format      in varchar2    default c_date_iso8601,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name.
- `p_value`: The attribute value to be written.
- `p_format`: The date format mask (default `APEX_JSON.C_DATE_ISO8601`).
- `p_write_null`: If `TRUE`, write `NULL` values. If `FALSE` (the default), do not write `NULL`s.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in timestamp,
    p_format      in varchar2    default c_timestamp_iso8601_ff,
    p_write_null  in boolean default false );
```

write an object attribute

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in timestamp with local time zone,
    p_format      in varchar2    default c_timestamp_iso8601_ff_tzr,
    p_write_null  in boolean default false );
```

write an object attribute

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in timestamp with time zone,
    p_format      in varchar2    default c_timestamp_iso8601_ff_tzd,
    p_write_null  in boolean default false );
```

write an object attribute

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in boolean,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name.
- `p_value`: The attribute value to be written.
- `p_write_null`: If `TRUE`, write `NULL` values. If `FALSE` (the default), do not write `NULL`s.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_values      in wwv_flow_t_varchar2,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name
- `p_values`: The `VARCHAR2` array values to be written
- `p_write_null`: If `TRUE`, write an empty array. If `FALSE` (the default), do not write an empty array.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_values      in wwv_flow_t_number,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name
- `p_values`: The `NUMBER` array values to be written
- `p_write_null`: If `TRUE`, write an empty array. If `FALSE` (the default), do not write an empty array.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_cursor      in out nocopy sys_refcursor );
```

**Parameters**

- `p_name`: The attribute name.
- `p_cursor`: The cursor.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_value       in sys.xmltype,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name.
- `p_value`: The attribute value to be written.
- `p_write_null`: If `TRUE`, write `NULL` values. If `FALSE` (the default), do not write `NULL`s.

### `write (procedure)`

```plsql
procedure write (
    p_values      in t_values,
    p_path        in varchar2 default '.',
    p0            in varchar2 default null,
    p1            in varchar2 default null,
    p2            in varchar2 default null,
    p3            in varchar2 default null,
    p4            in varchar2 default null,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_values`: Parsed JSON members.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.
- `p_write_null`: If `TRUE`, write `NULL` values. If `FALSE` (the default), do not write `NULL`s.

### `write (procedure)`

```plsql
procedure write (
    p_name        in varchar2,
    p_values      in t_values,
    p_path        in varchar2 default '.',
    p0            in varchar2 default null,
    p1            in varchar2 default null,
    p2            in varchar2 default null,
    p3            in varchar2 default null,
    p4            in varchar2 default null,
    p_write_null  in boolean default false );
```

**Parameters**

- `p_name`: The attribute name.
- `p_values`: Parsed JSON members.
- `p_path`: Index into `p_values`. p0 ... p4: Each %N in `p_path` will be replaced by `pN` and every i-th %s or %d will be replaced by the `p[i-1]`.
- `p_write_null`: If `TRUE`, write `NULL` values. If `FALSE` (the default), do not write `NULL`s.

### `write_context (procedure)`

```plsql
procedure write_context (
    p_context      in wwv_flow_exec_api.t_context,
    p_write_null   in boolean default false  );
```

### `write_context (procedure)`

```plsql
procedure write_context (
    p_name        in varchar2,
    p_context     in wwv_flow_exec_api.t_context,
    p_write_null  in boolean default false  );
```

**Parameters**

- `p_name`: The attribute name.
- `p_context`: The context handle from an `APEX_EXEC.OPEN_QUERY_CONTEXT` call.
- `p_write_null`: Whether to write (`TRUE`) or omit (`FALSE`) `NULL` values.

### `write_items (procedure)`

```plsql
procedure write_items (
    p_items      in out nocopy sys_refcursor,
    p_item_links in            t_links default null,
    p_links      in            t_links default null );
```

write values of given xmltype as "items" attribute.

### `write_links (procedure)`

```plsql
procedure write_links (
    p_links in t_links );
```

writes "links" attribute with given values

### `write_raw (procedure)`

```plsql
procedure write_raw (
    p_value  in varchar2 );
```

write an unescaped array attribute. use the escaping write() procedures instead, if possible.

### `write_raw (procedure)`

```plsql
procedure write_raw (
    p_value  in wwv_flow_global.vc_arr2 );
```

write an unescaped array attribute. use the escaping write() procedures instead, if possible.

### `write_raw (procedure)`

```plsql
procedure write_raw (
    p_name   in varchar2,
    p_value  in varchar2 );
```

write an unescaped object value. use the escaping write() procedures instead, if possible.

### `write_raw (procedure)`

```plsql
procedure write_raw (
    p_name   in varchar2,
    p_value  in clob );
```

write an unescaped object value. use the escaping write() procedures instead, if possible.
