# APEX_CLOUD_ARCHIVE

Source: `core/wwv_flow_cloud_archive.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_CLOUD_ARCHIVE`.

Full package contracts: [APEX_CLOUD_ARCHIVE](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_CLOUD_ARCHIVE.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `archive_applications (procedure)`

```plsql
procedure archive_applications(
    p_workspace_id          in number,
    p_header_id             in number   default null,
    p_application_id        in number   default null,
    p_version               in number   default null,
    p_archive_name          in varchar2 default null,
    p_comments              in varchar2 default null,
    p_retentions_in_days    in number   default 7);
```

### `archive_file (function)`

```plsql
function archive_file(
    p_workspace_id          in number,
    p_file_id               in number,
    p_header_id             in number   default null,
    p_version               in number   default null,
    p_archive_name          in varchar2 default null,
    p_comments              in varchar2 default null,
    p_retentions_in_days    in number   default 7,
    p_log                   in boolean  default true) return number;
```

### `archive_files (procedure)`

```plsql
procedure archive_files(
    p_header_id             in number,
    p_workspace_id          in number);
```

### `archive_files (procedure)`

```plsql
procedure archive_files(
    p_workspace_id          in number,
    p_files                 in wwv_flow_global.vc_arr2,
    p_version               in number   default null,
    p_archive_name          in varchar2 default null,
    p_comments              in varchar2 default null,
    p_retentions_in_days    in number   default 7);
```

### `archive_rest (procedure)`

```plsql
procedure archive_rest(
    p_header_id             in number,
    p_workspace_id          in number);
```

### `archive_workspace (procedure)`

```plsql
procedure archive_workspace(
    p_header_id             in number,
    p_workspace_id          in number);
```

### `create_header (function)`

```plsql
function create_header(
    p_workspace_id          in number,
    p_version               in number   default null,
    p_archive_name          in varchar2 default null,
    p_comments              in varchar2 default null,
    p_retentions_in_days    in number   default 7) return number;
```

### `incremental_archive (procedure)`

```plsql
procedure incremental_archive(
    p_workspace_id          in number,
    p_archive_name          in varchar2 default null,
    p_comments              in varchar2 default null,
    p_export_full_wksp      in varchar2 default 'N',
    p_retentions_in_days    in number   default 7);
```

### `purge_archives (procedure)`

```plsql
procedure purge_archives;
```

### `purge_versions (procedure)`

```plsql
procedure purge_versions(
    p_max_versions_to_retain    in number,
    p_log                       in boolean default true);
```
