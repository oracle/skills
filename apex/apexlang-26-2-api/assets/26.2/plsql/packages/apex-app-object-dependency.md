# APEX_APP_OBJECT_DEPENDENCY

Source: `core/modules/object_dependencies/wwv_flow_object_dependency_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_OBJECT_DEPENDENCY_API`.

This API enables building the Application Database Object Dependencies report on demand. It scans the application (or a page in the application) for all database objects that it depends on (including but not limited to…

Full package contracts: [APEX_APP_OBJECT_DEPENDENCY](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_APP_OBJECT_DEPENDENCY.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `clear_cache (procedure)`

```plsql
procedure clear_cache (
    p_application_id in number );
```

This procedure removes all cached dependency report data for a given application.

**Parameters**

- `p_application_id`: ID of the application for which cache is cleared.

**Example**

```plsql
begin
apex_app_object_dependency.clear_cache ( p_application_id => :app_id );
end;
```

### `scan (procedure)`

```plsql
procedure scan (
    p_application_id in number,
    p_page_id        in number   default null,
    p_options        in varchar2 default c_option_all );
```

This procedure generates the object dependency report. The procedure scans an application or a page in the application for all dependent database objects including but not limited to tables, views, procedures, functions, packages, and synonyms. It detects…

**Parameters**

- `p_application_id`: ID of the application to be analyzed.
- `p_page_id`: Set this parameter to analyze a single page of an application.
- `p_options`: Options include: - `c_option_all`- (Default) Scan all sources. - `c_option_dependencies` - Only scan for top-level dependencies (via `dba_dependencies`) only. - `c_option_identifiers`- Scan for detailed dependencies…

**Example**

```plsql
begin
apex_app_object_dependency.scan ( p_application_id => :app_id );
end;
```
