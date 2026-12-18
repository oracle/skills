# APEX_T_PARSER_ROW

Source: `core/types.sql` at `origin/release-26.1` (c7510cf46e); public SQL object type `WWV_FLOW_T_PARSER_ROW`.

Published API catalog: [Oracle APEX 26.1 API Reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `wwv_flow_t_export_file (constructor function)`

```plsql
constructor function wwv_flow_t_export_file (
    self                    in out nocopy wwv_flow_t_export_file,
    name                    in            varchar2,
    contents                in            clob,
    component_display_name  in            varchar2 default null,
    component_type          in            varchar2 default null,
    component_type_label    in            varchar2 default null,
    component_id            in            varchar2 default null );
```

### `wwv_flow_t_export_file (constructor function)`

```plsql
constructor function wwv_flow_t_export_file (
    self                    in out nocopy wwv_flow_t_export_file,
    name                    in            varchar2,
    contents                in            blob,
    component_display_name  in            varchar2 default null,
    component_type          in            varchar2 default null,
    component_type_label    in            varchar2 default null,
    component_id            in            varchar2 default null );
```

### `wwv_flow_t_export_file (constructor function)`

```plsql
constructor function wwv_flow_t_export_file (
    self                    in out nocopy wwv_flow_t_export_file,
    name                    in            varchar2,
    contents                in            clob,
    component_display_name  in            varchar2,
    component_type          in            varchar2,
    component_type_label    in            varchar2,
    component_id            in            varchar2 default null );
```

### `wwv_flow_t_export_file (constructor function)`

```plsql
constructor function wwv_flow_t_export_file (
    self                    in out nocopy wwv_flow_t_export_file,
    name                    in            varchar2,
    contents                in            blob,
    component_display_name  in            varchar2,
    component_type          in            varchar2,
    component_type_label    in            varchar2,
    component_id            in            varchar2 default null );
```
