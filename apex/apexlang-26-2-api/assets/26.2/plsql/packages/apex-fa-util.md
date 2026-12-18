# APEX_FA_UTIL

Source: `core/wwv_flow_fa_util_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_FA_UTIL_API`.

The `APEX_FA_UTIL` package is used to provide utilities to applications which are integrated with Fusion Applications instance.

Full package contracts: [APEX_FA_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_FA_UTIL.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `get_prerequisites_check (function)`

```plsql
function get_prerequisites_check
    return clob;
```

Return the status of all the prerequisites necessary to create APEX integrations with Fusion Applications instances. Note: Even though the returned JSON object may list multiple errors, that does not mean that fixing only those listed will cause subsequent checks to pass. This is because some later…

**Returns:** A CLOB containing a JSON formatted string. When decoded into a JSON object this will contain the attributes: `status`: A string with one of the values; `PASS`, `FAIL`, or `ERROR` `statusDetails`: An array of strings containing either a…

**Example**

```plsql
declare
l_json sys.json_object_t;
begin
l_json := sys.json_object_t.parse(
apex_fa_util.get_prerequisites_check
);
sys.dbms_output.put_line( 'Prerequisites Check' );
sys.dbms_output.put_line( 'Status:         ' || l_json.get_string( 'status'             ) );
sys.dbms_output.put_line( 'Status Details: ' || l_json.get( 'statusDetails' ).to_string() );
end;
```
