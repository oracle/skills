# APEX_DB_DICTIONARY

Source: `core/modules/db_dictionary/wwv_db_dictionary_dev.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_DB_DICTIONARY_DEV`.

Provide LLM-friendly database metadata descriptions

Full package contracts: [APEX_DB_DICTIONARY](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_DB_DICTIONARY.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `format_metadata (function)`

```plsql
function format_metadata(
    p_json                    in json,
    p_include_constraints     in boolean       default true,
    p_include_indexes         in boolean       default false,
    p_include_comments        in boolean       default true,
    p_include_annotations     in boolean       default true,
    p_include_domains         in boolean       default true,
    p_include_virtual_columns in boolean       default false,
    p_format                  in t_format_type default c_markdown )
    return clob;
```

### `format_metadata (function)`

```plsql
function format_metadata(
    p_json                    in clob,
    p_include_constraints     in boolean       default true,
    p_include_indexes         in boolean       default false,
    p_include_comments        in boolean       default true,
    p_include_annotations     in boolean       default true,
    p_include_domains         in boolean       default true,
    p_include_virtual_columns in boolean       default false,
    p_format                  in t_format_type default c_markdown )
    return clob;
```

**Parameters**

- `p_json`: JSON output from DBMS_DEVELOPER.GET_METADATA as `CLOB`
- `p_include_constraints`: Show constraints section (default `TRUE`)
- `p_include_indexes`: Show indexes section (default `FALSE`)
- `p_include_comments`: Show table/column comments (default `TRUE`)
- `p_include_annotations`: Show table/column annotations (default `TRUE`)
- `p_include_domains`: Show SQL Domain metadata section (default `TRUE`)
- `p_include_virtual_columns`: Include virtual columns in output (default `FALSE`)
- `p_format`: `C_MARKDOWN` (default) or `C_PLAIN`

**Returns:** `CLOB` containing formatted table description.

### `get_metadata (function)`

```plsql
function get_metadata(
    p_name        in varchar2,
    p_schema      in varchar2 default null,
    p_object_type in varchar2 default null,
    p_level       in varchar2 default 'TYPICAL',
    p_etag        in raw      default null )
$IF sys.dbms_db_version.version >= 21 $THEN
    return json;
```

Wrapper for APEX for dbms_developer.get_metadata, e.g. when needing to call this from within an APEX application. Note: The return value may be passed as is to `APEX_DB_DICTIONARY.FORMAT_METADATA`.

**Parameters**

- `p_name`: The object name. A synonym of the object name can also be provided. It is case sensitive and should be provided as it appears in the data dictionary.
- `p_schema`: The schema name. The default is the current user. It is case sensitive and should be provided as it appears in the data dictionary.
- `p_object_type`: The type of object that you want to be retrieved. This is optional as name resolution can also be done without specifying object_type. Supported values: TABLE, INDEX, and VIEW
- `p_level`: The level of detail. The default is TYPICAL. 'BASIC' (just the columns) 'TYPICAL' (includes constraints and constraints) or 'ALL' (includes storage info etc.)
- `p_etag`: A unique identifier for a specific version of the document. This etag value lets an application determine whether the content of a particular version of a document is the same as that of another version.

**Returns:** Metadata in JSON form, as `JSON` on Database 21c and later and as `CLOB` on earlier supported releases.

### `get_primary_key_columns (function)`

```plsql
function get_primary_key_columns(
    p_table     in varchar2,
    p_owner     in varchar2 default null,
    p_delimiter in varchar2 default ',' )
    return varchar2;
```

Return comma-delimited list of column names in the primary key. Returns NULL if no PK constraint exists.

**Parameters**

- `p_table`: Name of the object (table or view). May include the owner, e.g. 'HR.EMP'.
- `p_owner`: (optional) is the owner of the object (default current user).
- `p_delimiter`: Delimiter used between column names (default ',').

**Returns:** Comma-delimited list of primary key column names, or `NULL` if no primary key constraint exists.

### `get_tables_array (function)`

```plsql
function get_tables_array(
    p_regex       in varchar2 default null,
    p_owner       in varchar2 default null,
    p_object_type in varchar2 default null )
    return wwv_flow_t_varchar2;
```

Get list of table/view names matching regex criteria. Note: If p_regex is null (after trim), an empty array is returned.

**Parameters**

- `p_regex`: Regular expression for object names.
- `p_owner`: Owner of the tables/views (default current user).
- `p_object_type`: 'TABLE' or 'VIEW'; default NULL means both.

**Returns:** Array of fully qualified names in the format "OWNER"."OBJECT_NAME".

### `get_tables_json (function)`

```plsql
function get_tables_json(
    p_regex               in varchar2 default null,
    p_owner               in varchar2 default null,
    p_object_type         in varchar2 default null,
    p_include_comments    in boolean  default true,
    p_include_annotations in boolean  default true )
$IF sys.dbms_db_version.version >= 21 $THEN
    return json;
```

Get list of table/view names matching regex criteria as JSON. Note: If p_regex is null (after trim), an empty JSON array is returned.

**Parameters**

- `p_regex`: Regular expression for object names.
- `p_owner`: Owner of the tables/views (default current user).
- `p_object_type`: 'TABLE' or 'VIEW'; default NULL means both.
- `p_include_comments`: Include table/view comments and comment-derived attributes (default TRUE).
- `p_include_annotations`: Include table/view annotations (default TRUE).

**Returns:** JSON array of objects. Each object includes: owner: object owner name: object name type: TABLE or VIEW comment: base table/view comment text, excluding embedded common attributes (when present and requested) annotations: table/view…

### `get_tables_summary (function)`

```plsql
function get_tables_summary(
    p_regex               in varchar2      default null,
    p_owner               in varchar2      default null,
    p_object_type         in varchar2      default null,
    p_include_comments    in boolean       default true,
    p_include_annotations in boolean       default true,
    p_format              in t_format_type default c_markdown )
    return clob;
```

Get list of table/view summaries formatted as markdown or plain text.

**Parameters**

- `p_regex`: Regular expression for object names.
- `p_owner`: Owner of the tables/views (default current user).
- `p_object_type`: 'TABLE' or 'VIEW'; default NULL means both.
- `p_include_comments`: Include table/view comments and comment-derived attributes (default TRUE).
- `p_include_annotations`: Include table/view annotations (default TRUE).
- `p_format`: c_markdown (default) or c_plain.

**Returns:** CLOB summary for all matching tables/views, including requested annotations and/or comment-derived attributes.

### `get_table_info (function)`

```plsql
function get_table_info(
    p_table_names             in varchar2,
    p_include_constraints     in boolean       default true,
    p_include_indexes         in boolean       default false,
    p_include_comments        in boolean       default true,
    p_include_annotations     in boolean       default true,
    p_include_domains         in boolean       default true,
    p_include_virtual_columns in boolean       default false,
    p_format                  in t_format_type default c_markdown )
    return clob;
```

**Parameters**

- `p_table_names`: Comma-separated list of table/view names (e.g., 'EMP, DEPT, EMP_VIEW'). Include the owner (e.g. 'HR.EMP, HR.DEPT') if not owned by the current user. For case-sensitive quoted identifiers, include the quotes (e.g.…
- `p_include_constraints`: Show constraints section (default TRUE)
- `p_include_indexes`: Show indexes section (default FALSE)
- `p_include_comments`: Show table/column comments (default TRUE)
- `p_include_annotations`: Show table/column annotations (default TRUE)
- `p_include_domains`: Show SQL Domain metadata section (default TRUE)
- `p_include_virtual_columns`: Include virtual columns in output (default FALSE)
- `p_format`: c_markdown (default) or c_plain

**Returns:** CLOB containing formatted descriptions for all requested tables/views

### `get_table_info (function)`

```plsql
function get_table_info(
    p_table_array             in wwv_flow_t_varchar2,
    p_include_constraints     in boolean       default true,
    p_include_indexes         in boolean       default false,
    p_include_comments        in boolean       default true,
    p_include_annotations     in boolean       default true,
    p_include_domains         in boolean       default true,
    p_include_virtual_columns in boolean       default false,
    p_format                  in t_format_type default c_markdown )
    return clob;
```

**Parameters**

- `p_table_array`: Array of table/view names, e.g. wwv_flow_t_varchar2('EMP','DEPT') Optionally, include the owner, e.g. wwv_flow_t_varchar2('HR.EMP, HR.DEPT') if not owned by the current user. Enclose in double-quotes if the identifier…
- `p_include_constraints`: Show constraints section (default TRUE)
- `p_include_indexes`: Show indexes section (default FALSE)
- `p_include_comments`: Show table/column comments (default TRUE)
- `p_include_annotations`: Show table/column annotations (default TRUE)
- `p_include_domains`: Show SQL Domain metadata section (default TRUE)
- `p_include_virtual_columns`: Include virtual columns in output (default FALSE)
- `p_format`: c_markdown (default) or c_plain

**Returns:** CLOB containing formatted descriptions for all tables/views

### `get_table_info_regex (function)`

```plsql
function get_table_info_regex(
    p_regex                   in varchar2,
    p_owner                   in varchar2      default null,
    p_object_type             in varchar2      default null,
    p_include_constraints     in boolean       default true,
    p_include_indexes         in boolean       default false,
    p_include_comments        in boolean       default true,
    p_include_annotations     in boolean       default true,
    p_include_domains         in boolean       default true,
    p_include_virtual_columns in boolean       default false,
    p_format                  in t_format_type default c_markdown )
    return clob;
```

Get formatted metadata for one or more tables and/or views, search via regex

**Parameters**

- `p_regex`: Regular expression used to search the tables and views e.g. '^EBA_' to find tables whose names start with EBA_ '.' to get all tables and views in the schema
- `p_owner`: Owner of the tables and views (default is current user)
- `p_object_type`: 'TABLE' to only search table names 'VIEW' to only search view names (default NULL for both tables and views)
- `p_include_constraints`: Show constraints section (default TRUE)
- `p_include_indexes`: Show indexes section (default FALSE)
- `p_include_comments`: Show table/column comments (default TRUE)
- `p_include_annotations`: Show table/column annotations (default TRUE)
- `p_include_domains`: Show SQL Domain metadata section (default TRUE)
- `p_include_virtual_columns`: Include virtual columns in output (default FALSE)
- `p_format`: c_markdown (default) or c_plain

**Returns:** CLOB containing formatted descriptions for all tables/views matching the regex

### `is_supported (function)`

```plsql
function is_supported
    return boolean;
```

Return true if dbms_developer is supported on this instance

**Returns:** `TRUE` if `DBMS_DEVELOPER` is available on this instance; otherwise `FALSE`.
