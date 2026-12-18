# APEX_APPLICATION_GLOBAL

Source: `core/wwv_flow_global.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_GLOBAL`.

Oracle APEX global package variables.

Full package contracts: [APEX_APPLICATION_GLOBAL](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_APPLICATION_GLOBAL.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `g_cloud (function)`

```plsql
function g_cloud return boolean;
```

### `g_cloud (function)`

```plsql
function g_cloud return boolean
is
begin
    return g_cloud_value;
```

### `g_cloud_yn (function)`

```plsql
function g_cloud_yn return varchar2;
```

### `g_cloud_yn (function)`

```plsql
function g_cloud_yn return varchar2
is
begin
    return case when g_cloud_value then 'Y' else 'N' end;
```
