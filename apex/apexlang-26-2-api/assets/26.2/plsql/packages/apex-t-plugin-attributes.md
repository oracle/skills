# APEX_T_PLUGIN_ATTRIBUTES

Source: `core/wwv_flow_t_plugin_attributes.sql` at `origin/release-26.2` (c343ad76cd); public SQL object type `WWV_FLOW_T_PLUGIN_ATTRIBUTES`.

Object type that for reading plug-in attributes

Published API catalog: [Oracle APEX 26.2 API Reference](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `put (member procedure)`

```plsql
member procedure put (
    p_key   in varchar2,
    p_value in varchar2 );
```

Used for Rest Sources

### `wwv_flow_t_plugin_attributes (constructor function)`

```plsql
constructor function wwv_flow_t_plugin_attributes (
    self    in out nocopy wwv_flow_t_plugin_attributes,
    p_json  in clob );
```

### `wwv_flow_t_plugin_attributes (constructor function)`

```plsql
constructor function wwv_flow_t_plugin_attributes (
    self    in out nocopy wwv_flow_t_plugin_attributes,
    p_plist in wwv_flow_t_varchar2 );
```
