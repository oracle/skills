# APEX_EXPORT

Source: `core/wwv_flow_export_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_EXPORT_API`.

The `APEX_EXPORT` package provides APIs to export the definitions of applications, files, feedback and workspaces to text files.

Full package contracts: [APEX_EXPORT](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_EXPORT.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `get_application (function)`

```plsql
function get_application (
    p_application_id          in number,
    p_type                    in t_export_type       default c_type_sql,
    p_split                   in boolean             default false,
    p_with_date               in boolean             default false,
    p_with_ir_public_reports  in boolean             default false,
    p_with_ir_private_reports in boolean             default false,
    p_with_ir_notifications   in boolean             default false,
    p_with_translations       in boolean             default false,
    p_with_pkg_app_mapping    in boolean             default false,
    p_with_original_ids       in boolean             default false,
    p_with_no_subscriptions   in boolean             default false,
    p_with_comments           in boolean             default true,
    p_with_supporting_objects in varchar2            default null,
    p_with_acl_assignments    in boolean             default false,
    p_components              in wwv_flow_t_varchar2 default null,
    p_with_audit_info         in t_audit_type        default null,
    p_with_runtime_instances  in wwv_flow_t_varchar2 default null )
    return wwv_flow_t_export_files;
```

This function exports the given application and optionally splits the application definition into multiple files. The optional `p_with_%` parameters can be used to include additional information in the export.

**Parameters**

- `p_application_id`: The application ID.
- `p_type`: Comma-delimited list of export types to perform: - APEXLANG - export the APEX application meta data in the readable and importable APEXlang format. - SQL - export the APEX application meta data in the importable SQL…
- `p_split`: If `TRUE`, splits the definition into discrete elements that can be stored in separate files. If `FALSE`, the result is a single file.
- `p_with_date`: If `TRUE`, include export date and time in the result.
- `p_with_ir_public_reports`: If `TRUE`, include public reports that a user saved.
- `p_with_ir_private_reports`: If `TRUE`, include private reports that a user saved.
- `p_with_ir_notifications`: If `TRUE`, include report notifications.
- `p_with_translations`: If `TRUE`, include application translation mappings and all text from the translation repository.
- `p_with_pkg_app_mapping`: This parameter is obsolete.
- `p_with_original_ids`: If `TRUE`, export with the IDs as they were when the application was imported.
- `p_with_no_subscriptions`: If `FALSE`, components contain subscription references.
- `p_with_comments`: If `TRUE`, include all comments.
- `p_with_supporting_objects`: - If `Y`, export supporting objects. - If `I`, automatically install on import. - If `N`, do not export supporting objects. - If `NULL`, the application's 'Include in Export' deployment value is used.
- `p_with_acl_assignments`: If `TRUE`, export ACL user role assignments.
- `p_components`: - If not `NULL`, export only given components (array elements should be of form `<type>:<name>`, e.g. `PAGE:42`, or `MESSAGE:12345`). - Use `%` to indicate that all components of the given type should be exported, for…
- `p_with_audit_info`: Specifies the detail of audit information to include: - NULL - export will not include any audit information - NAMES_AND_DATES - export will include created on, created by, updated on, updated by values if they exist.…

**Returns:** A table of `apex_t_export_file`. Unless the caller passes `p_split=>true` to the function, the result will be a single file.

### `get_feedback (function)`

```plsql
function get_feedback (
    p_workspace_id      in number,
    p_with_date         in boolean  default false,
    p_since             in date     default null,
    p_deployment_system in varchar2 default null )
    return wwv_flow_t_export_files;
```

This function exports user feedback to the development environment, or developer feedback to the deployment environment.

**Parameters**

- `p_workspace_id`: The workspace ID.
- `p_with_date`: If `TRUE`, include export date and time in the result.
- `p_since`: If set, only export feedback that has been gathered since the given date.
- `p_deployment_system`: If `NULL`, export user feedback. If not `NULL`, export developer feedback for the given deployment system.

**Returns:** A table of `apex_t_export_file`.

### `get_workspace (function)`

```plsql
function get_workspace (
    p_workspace_id          in number,
    p_with_date             in boolean default false,
    p_with_team_development in boolean default false,
    p_with_misc             in boolean default false )
    return wwv_flow_t_export_files;
```

This function exports the given workspace's definition and users. The optional `p_with_%`parameters which all default to false can be used to include additional information in the export.

**Parameters**

- `p_workspace_id`: The workspace ID.
- `p_with_date`: If `TRUE`, include export date and time in the result.
- `p_with_team_development`: If `TRUE`, include team development data.
- `p_with_misc`: If `TRUE`, include data from SQL Workshop, mail logs, etc. in the export.

**Returns:** A table of `apex_t_export_file`.

### `get_workspace_files (function)`

```plsql
function get_workspace_files (
    p_workspace_id in number,
    p_with_date    in boolean default false )
    return wwv_flow_t_export_files;
```

This function exports the given workspace's static files.

**Parameters**

- `p_workspace_id`: The workspace ID.
- `p_with_date`: If `TRUE`, include export date and time in the result.

**Returns:** A table of `apex_t_export_file`. The result is a single file, splitting into multiple files will be implemented in a future release.

### `unzip (function)`

```plsql
function unzip (
    p_source_zip in blob )
    return wwv_flow_t_export_files;
```

This functions extracts and decompresses all the files from a ZIP archive. It is intended for use with the routines in the `APEX_APPLICATION_INSTALL` package and assumes that all of the files in the ZIP archive are in a text format, such as SQL scripts… Note: All text content in the ZIP file must be encoded as UTF-8.

**Parameters**

- `p_source_zip`: A BLOB containing the ZIP archive.

**Returns:** A table of `apex_t_export_file` containing the name and contents (converted to text format) of each file from the ZIP archive.

### `zip (function)`

```plsql
function zip (
    p_source_files wwv_flow_t_export_files,
    p_extra_files  wwv_flow_t_export_files default wwv_flow_t_export_files() )
    return blob;
```

This functions compresses a list of files, usually obtained from one of the `APEX_EXPORT` routines, into a single BLOB containing a ZIP archive. All file names within the archive must be unique to prevent the accidental overwriting of files in the… Note: All text content in the resultant ZIP file will be encoded as…

**Returns:** A BLOB containing the compressed application files and any extra files, in ZIP format.
