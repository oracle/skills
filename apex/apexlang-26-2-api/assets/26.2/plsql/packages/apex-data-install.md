# APEX_DATA_INSTALL

Source: `core/wwv_data_pkg_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_DATA_PKG_API`.

The `APEX_DATA_INSTALL` provides the ability to install the data from a Data Package produced in Supporting Objects install scripts. The data is contained in a JSON document as part of the static application files.

Full package contracts: [APEX_DATA_INSTALL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_DATA_INSTALL.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `load_supporting_object_data (procedure)`

```plsql
procedure load_supporting_object_data(
    p_table_name            in varchar2,
    p_delete_after_install  in boolean,
    p_app_id                in number  default null);
```

Copyright (c) 2021, 2023, Oracle and/or its affiliates. The `APEX_DATA_INSTALL` provides the ability to install the data from a Data Package produced in Supporting Objects install scripts. The data is contained in a JSON document as part of the static…

**Parameters**

- `p_table_name`: Name of the table where the data will be deposited.
- `p_delete_after_install`: Indicates if files are removed after installing supporting objects. Default `TRUE`.
- `p_app_id`: APEX application ID of the application that contains the static files associated with a data migration export. This can be used from SQL Workshop outside the context of installing supporting objects, enabling a…

**Example**

```plsql
declare
l_table_name    constant varchar2(30) := 'EMP';
begin
apex_data_install.load_supporting_object_data(
p_table_name            => l_table_name,
p_delete_after_install  => true,
p_app_id                => 100 );
end;
```
