# APEX_DG_DATA_GEN routines, part 1

[API index](./apex-dg-data-gen.md) · Source `core/wwv_dg_data_gen_api.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_DG_DATA_GEN](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_DG_DATA_GEN.html).

### `add_blueprint (procedure)`

```plsql
procedure add_blueprint
   (p_name                  in varchar2,
    p_display_name          in varchar2 default null,
    p_description           in varchar2 default null,
    p_lang                  in varchar2 default 'en',
    p_default_schema        in varchar2 default null,
    p_blueprint_id          out number
   );
```

This procedure creates a blueprint which is a collection of tables with corresponding columns and data generation attributes.

**Parameters**

- `p_display_name`: Friendly display name.
- `p_description`: Description of the blueprint.
- `p_lang`: Blueprint language determines values from built-in data sources. If the built-in data source has no records in this language, 'en' is used.
- `p_default_schema`: The default schema name for the blueprint.
- `p_blueprint_id`: ID of the added blueprint (OUT).

### `add_blueprint_from_file (procedure)`

```plsql
procedure add_blueprint_from_file
    (p_filename              in varchar2,
     p_application_id        in number default null,
     p_override_name         in varchar2 default null,
     p_replace               in boolean default FALSE,
     p_blueprint_id          out number
    );
```

This procedure imports a `JSON` blueprint from a workspace or application file. The file should be `JSON`, containing a correct blueprint definition..

**Parameters**

- `p_application_id`: ID of the application, or `NULL` for workspace files.
- `p_override_name`: Name of blueprint, this will override the name provided in the file.
- `p_replace`: Return error if blueprint exists and `p_replace` equals `FALSE`. Will replace the blueprint (or `p_override_name` if provided).
- `p_blueprint_id`: ID of the imported blueprint (OUT).

### `add_blueprint_from_tables (procedure)`

```plsql
procedure add_blueprint_from_tables
   (p_name                  in varchar2,
    p_tables                in wwv_flow_t_varchar2,
    p_preserve_case         in varchar2 default 'N',
    p_exclude_columns       in wwv_flow_t_varchar2 default c_empty_t_varchar2,
    p_description           in varchar2 default null,
    p_lang                  in varchar2 default 'en',
    p_default_schema        in varchar2 default null,
    p_blueprint_id          out number
   );
```

This procedure creates a blueprint and adds the tables specified based on the data dictionary.

**Parameters**

- `p_tables`: List of tables and the number of records. The format is: `apex_t_varchar2('<Table name>:[Rows]',...)`. E.g.: `apex_t_varchar2('PRODUCTS:10','CUSTOMERS:50', 'SALES:1000')`. The ordering of tables should be: master…
- `p_preserve_case`: Defaults to 'N' which forces table name to upper-case, if 'Y' preserves casing of table.
- `p_exclude_columns`: String array (`apex_t_varchar2`) of column names to exclude from the auto column generation. The excluded columns parameter will be applied to all tables in the `p_tables` parameter.
- `p_description`: Description of blueprint.
- `p_lang`: Blueprint language determines values from built-in data sources. If the built-in data source has no records in this language, 'en' is used.
- `p_default_schema`: The default schema name for the blueprint.
- `p_blueprint_id`: ID of the added blueprint (OUT).

### `add_column (procedure)`

```plsql
procedure add_column
    (p_blueprint             in varchar2,
     p_sequence              in pls_integer,
     p_table_name            in varchar2,
     p_column_name           in varchar2,
     p_preserve_case         in varchar2 default 'N',
     p_display_name          in varchar2 default null,
     p_max_length            in number default 4000,
     p_multi_value           in varchar2 default 'N',
     p_mv_format             in varchar2 default 'JSON',
     p_mv_unique             in varchar2 default 'Y',
     p_mv_delimiter          in varchar2 default ':',
     p_mv_min_entries        in integer default 1,
     p_mv_max_entries        in integer default 2,
     p_mv_partition_by       in varchar2 default null,
     p_lang                  in varchar2 default 'en',
     p_data_source_type      in varchar2,
     p_data_source           in varchar2 default null,
     p_ds_preserve_case      in varchar2 default 'N',
     p_min_numeric_value     in number default 1,
     p_max_numeric_value     in number default 10,
     p_numeric_precision     in number default 0,
     p_min_date_value        in date default null,
     p_max_date_value        in date default null,
     p_format_mask           in varchar2 default c_json_date_format,
     p_date_precision        in varchar2 default null,
     p_sequence_start_with   in number default 1,
     p_sequence_increment    in number default 1,
     p_depends_on            in varchar2 default null,
     p_formula               in varchar2 default null,
     p_formula_lang          in varchar2 default 'PLSQL',
     p_custom_attributes     in varchar2 default null,
     p_percent_blank         in number default 0,
     p_column_id             out number
    );
```

This procedure adds a column to the blueprint table.

**Parameters**

- `p_sequence`: 1 for first column, 2 for second etc.
- `p_table_name`: Table name as known to blueprint. Checks exact case first, then checks upper-case.
- `p_column_name`: Name of the column.
- `p_preserve_case`: Defaults to 'N' which forces column name to upper-case, if 'Y' preserves casing of parameter.
- `p_display_name`: A friendly name for a given table.
- `p_max_length`: When generating data (e.g. latin text) substring to this.
- `p_multi_value`: 'Y' or 'N' (currently available for `BUILTIN` table data and `INLINE` data). `BUILTIN` table data will be distinct. `INLINE` data will be distinct if all values appear once (red,1;blue,1;green,1). Will allow duplicates…
- `p_mv_format`: `DELIMITED` (based upon p_mv_delimiter) or `JSON` (e.g. {"p_column_name" : ["sympton1","sympton2"]} ).
- `p_mv_unique`: 'Y' indicates values will not repeat within the multi-value column, `N` indicates values may repeat.
- `p_mv_delimiter`: Delimiter for a `DELIMITED`.
- `p_mv_min_entries`: Minimum values in a multi value list.
- `p_mv_max_entries`: Maximum values in a multi value list.
- `p_mv_partition_by`: This value must match a column in the same built-in data source, e.g. if `p_data_source` is "car.model", this value might be "make" because "car.make" is valid.
- `p_lang`: language code 'en', 'de', 'es' *** not currently used.
- `p_data_source_type`: -`DATA_SOURCE` -`BUILTIN` -`BLUEPRINT` -`INLINE` -`SEQUENCE` -`FORMULA` (requires `p_data_source` to be `NULL`).
- `p_data_source`: Can equals one of the following: - `DATA_SOURCE` => `DATA_SOURCE_NAME.COLUMN_NAME` (column names case follows p_ds_preserve_case and by default will upper-case). - `BUILTIN` => see built-in list, must match exactly a…
- `p_ds_preserve_case`: If `p_data_source_type` in (`DATA_SOURCE.BLUEPRINT`) and `p_ds_preserve_case = 'N' then the data source will be upper-case to match an upper-case `table_name.column_name`.
- `p_min_numeric_value`: Minimum numeric value, values equal or greater than this value (only used in `BUILTIN` functions).
- `p_max_numeric_value`: Maximum numeric value, values (only used in `BUILTIN` functions).
- `p_numeric_precision`: 0=no decimal values, -1=round to ten, positive integer=# of decimal places.
- `p_min_date_value`: Minimum date value, values equal or greater than this value (only used in `BUILTIN` functions).
- `p_max_date_value`: Maximum date value, must be greater than or equal to `p_min_date_value`, if specified (only used in `BUILTIN` functions).
- `p_format_mask`: Format mask when datatype is a date.
- `p_date_precision`: `YEAR, QUARTER, MONTH, WEEK, DAY, HOUR, MINUTE, SECOND`. Note that: *** not implemented.
- `p_sequence_start_with`: Only used when `p_data_source_type = SEQUENCE`.
- `p_sequence_increment`: Only used when `p_data_source_type = SEQUENCE`.
- `p_depends_on`: Only populate when another column in this row is equal to value (including `NULL`). Note that it is not implemented.
- `p_formula`: Allows referencing columns in this row, PL/SQL expressions that can reference columns defined in this blueprint row. E.g. `{FIRST_NAME}||'.'||{LAST_NAME}||'.insum.ca'`. (Note that substitutions are case sensitive and…
- `p_formula_lang`: PL/SQL and Javascript. References columns in this table as `{column_name}`. only PLSQL implemented.
- `p_custom_attributes`: For future expansion.
- `p_percent_blank`: 0-100. This is applied prior to all formulas. If this column is referenced in a formula, the formula will have a blank when appropriate. A formula on this column, however, may cause the column to not be blank.
- `p_column_id`: ID of the added column (OUT).

### `add_data_source (procedure)`

```plsql
procedure add_data_source
    (p_blueprint             in varchar2,
     p_name                  in varchar2,
     p_data_source_type      in varchar2,
     p_table                 in varchar2 default null,
     p_preserve_case         in varchar2 default 'N',
     p_sql_query             in varchar2 default null,
     p_where_clause          in varchar2 default null,
     p_inline_data           in clob     default null,
     p_order_by_column       in varchar2 default null,
     p_data_source_id        out number
    );
```

This procedure creates a data source which identifies a table or query from which you can source data values.

**Parameters**

- `p_name`: Name of a data source. Name is upper-case and must be 26 characters or less.
- `p_data_source_type`: `TABLE`, `SQL_QUERY`.
- `p_table`: For source type equals `TABLE`. Typically this will match `p_name`.
- `p_preserve_case`: Defaults to 'N' which forces `p_table_name` to upper-case, if 'Y' preserves casing of `p_table`.
- `p_sql_query`: For `p_data_source_type` equals `SQL_QUERY`.
- `p_where_clause`: For `p_data_source_type` equals `TABLE`, this adds the `WHERE` clause. Do not include `WHERE` keyword. E.g. `deptno <= 20`.
- `p_inline_data`: This will be used for `p_data_source_type JSON_DATA`.
- `p_order_by_column`: Not used.
- `p_data_source_id`: The ID of the added data source (OUT).

### `add_table (procedure)`

```plsql
procedure add_table
    (p_blueprint             in varchar2,
     p_sequence              in pls_integer,
     p_table_name            in varchar2,
     p_preserve_case         in varchar2 default 'N',
     p_display_name          in varchar2 default null,
     p_singular_name         in varchar2 default null,
     p_plural_name           in varchar2 default null,
     p_rows                  in number   default 0,
     p_max_rows              in number   default null,
     p_use_existing_table    in varchar2 default 'N',
     p_exclude_columns       in wwv_flow_t_varchar2 default c_empty_t_varchar2,
     p_table_id              out number
    );
```

This procedure adds a destination table for the generated data.

**Parameters**

- `p_sequence`: 1 for first table, 2 for second etc.
- `p_table_name`: Name of table that can exist or not exist.
- `p_preserve_case`: Defaults to 'N' which forces table name to upper-case, if 'Y' preserves casing of parameter.
- `p_display_name`: Friendly display name.
- `p_singular_name`: Singular friendly name.
- `p_plural_name`: Plural friendly name.
- `p_rows`: Number of rows to generate for this table.
- `p_max_rows`: If `NULL` then `p_rows` determines the number of rows, else random rows between `p_rows` and `p_max_rows` will be used when generating output.
- `p_use_existing_table`: If 'Y', uses the data dictionary to auto generate columns. The automatic blueprint column creation supports the following data source mapping rules: Foreign key data generation (populates the column with keys from the…
- `p_exclude_columns`: String array (`apex_t_varchar2`) of column names to exclude from the auto column generation.
- `p_table_id`: ID of the added table (OUT)

### `export_blueprint (function)`

```plsql
function export_blueprint
    (p_name                  in varchar2,
     p_pretty                in varchar2 default 'Y'
    ) return clob;
```

This function exports a blueprint in `JSON` format.

**Parameters**

- `p_pretty`: 'Y' to return pretty results, all other values do not.

**Returns:** Returns the blueprint as a `JSON` document in a `CLOB`.

### `generate_data (procedure)`

```plsql
procedure generate_data
    (p_blueprint            in         varchar2,
     p_format               in         varchar2,
     p_blueprint_table      in         varchar2 default null,
     p_row_scaling          in         number default 100,
     p_stop_after_errors    in         number default c_max_error_count,
     p_output               out nocopy blob,
     p_file_ext             out nocopy varchar2,
     p_mime_type            out nocopy varchar2,
     p_errors               out nocopy clob
    );
```

**Parameters**

- `p_format`: Can be set to one of the following options: - `SQL INSERT` outputs a sql script. - `CSV` outputs a single CSV for one table or a ZIP of CSVs for multiple tables. - `JSON` outputs JSON file. - `INSERT INTO` generates…
- `p_blueprint_table`: `NULL` for all tables. If not `NULL`, will generate data only for designated table. If not `NULL`, must be table name of a table within the blueprint. Note that this value is case sensitive.
- `p_row_scaling`: Will scale the number of rows defined into the blueprint by this percentage value.
- `p_stop_after_errors`: How many errors can happen before the process is stopped. This is only applicable for `INSERT INTO`.
- `p_output`: The `BLOB` to hold the output. `NULL` for `INSERT INTO` and `FAST INSERT INTO`.
- `p_file_ext`: The file extension of the output. `NULL` for `INSERT INTO` and `FAST INSERT INTO`.
- `p_mime_type`: The mime type of the output. `NULL` for `INSERT INTO` and `FAST INSERT INTO`.
- `p_errors`: `JSON` output of any errors. `NULL` upon success.

### `generate_data (procedure)`

```plsql
procedure generate_data
    (p_blueprint            in         varchar2,
     p_format               in         varchar2,
     p_blueprint_table      in         varchar2 default null,
     p_row_scaling          in         number default 100,
     p_stop_after_errors    in         number default c_max_error_count,
     p_output               out nocopy clob,
     p_file_ext             out nocopy varchar2,
     p_mime_type            out nocopy varchar2,
     p_errors               out nocopy clob
    );
```

**Parameters**

- `p_format`: Can be set to one of the following options: - `SQL INSERT` outputs a sql script. - `CSV` outputs a single CSV for one table or a ZIP of CSVs for multiple tables. - `JSON` outputs JSON file. - `INSERT INTO` generates…
- `p_blueprint_table`: `NULL` for all tables. If not `NULL`, will generate data only for designated table. If not `NULL`, must be table name of a table within the blueprint. Note that this value is case sensitive.
- `p_row_scaling`: Will scale the number of rows defined into the blueprint by this percentage value.
- `p_stop_after_errors`: How many errors can happen before the process is stopped. This is only applicable for `INSERT INTO`.
- `p_output`: The `CLOB` to hold the output. `NULL` for `INSERT INTO` and `FAST INSERT INTO`.
- `p_file_ext`: The file extension of the output. `NULL` for `INSERT INTO` and `FAST INSERT INTO`.
- `p_mime_type`: The mime type of the output. `NULL` for `INSERT INTO` and `FAST INSERT INTO`.
- `p_errors`: `JSON` output of any errors. `NULL` upon success.

### `generate_data_into_collection (procedure)`

```plsql
procedure generate_data_into_collection
    (p_blueprint            in         varchar2,
     p_format               in         varchar2,
     p_blueprint_table      in         varchar2 default null,
     p_row_scaling          in         number default 100,
     p_stop_after_errors    in         number default c_max_error_count,
     p_errors               out nocopy clob
    );
```

This procedure is similar to the download functionality, however it puts the results into an APEX collection named `APEX$DG$[BLUEPRINT_NAME]`. Output will be stored in the collection. CLOB001 => The `CLOB` to hold the output. `NULL` for `INSERT INTO` and…

**Parameters**

- `p_format`: - `SQL INSERT` outputs a SQL script. - `CSV` outputs a single CSV for one table or a ZIP of CSVs for multiple tables. - `JSON` outputs JSON file - `INSERT INTO` generates the `SQL INSERT` script and runs the insert…
- `p_blueprint_table`: `NULL` for all tables. If not `NULL`, will generate data only for designated table. If not `NULL`, must be table name of a table within the blueprint. Note that this value is case sensitive.
- `p_row_scaling`: Will scale the number of rows defined into the blueprint by this percentage value.
- `p_stop_after_errors`: How many errors can happen before the process is stopped, applies only for `INSERT INTO`.
- `p_errors`: `JSON` output of any errors. `NULL` upon success.

### `get_blueprint_id (function)`

```plsql
function get_blueprint_id
    (p_name in varchar2
    ) return number;
```

This function returns the blueprint ID from the name.

**Returns:** Returns the ID of the blueprint

### `get_bp_table_id (function)`

```plsql
function get_bp_table_id(p_bp_id        in number,
                         p_table_name   in varchar2) return number;
```

Given a `blueprint_id` and table name, this function returns the `table_id`. The function checks first for upper-case `p_table_name`, if not found, it performs `upper(p_table_name)`.

**Parameters**

- `p_table_name`: The name of the table.

**Returns:** Returns the table ID

### `get_example (function)`

```plsql
function get_example
     (p_friendly_name     in  varchar2,
      p_lang              in  varchar2 default 'en',
      p_rows              in  number default 5) return wwv_flow_t_varchar2;
```

This function generates example data for a friendly name. The function will return a (user specified) number of examples, showing the data that can be expected when using this friendly name.

**Parameters**

- `p_lang`: The language (optional).
- `p_rows`: Number of rows (examples) to return.

### `get_weighted_inline_data (function)`

```plsql
function get_weighted_inline_data
    (p_data in varchar2
    ) return wwv_flow_t_varchar2;
```

This function generates inline rows from a semi colon (;) delimited list of values. For each value add a comma to define weight. E.g. "F,45;M,30".

### `import_blueprint (procedure)`

```plsql
procedure import_blueprint
    (p_clob                  in clob,
     p_override_name         in varchar2 default null,
     p_replace               in boolean default FALSE,
     p_blueprint_id          out number
    );
```

This procedure imports a `JSON` blueprint.

**Parameters**

- `p_override_name`: Name of blueprint, overrides the name provided in `p_clob`.
- `p_replace`: Returns error if blueprint exists and `p_replace` is `FALSE`. Replace the blueprint (or `p_override_name` if provided).
- `p_blueprint_id`: ID of the imported blueprint (OUT)

### `preview_blueprint (procedure)`

```plsql
procedure preview_blueprint
    (p_blueprint         in varchar2,
     p_table_name        in varchar2 default null,
     p_number_of_rows    in number default 50,
     p_data_collection   in varchar2,
     p_header_collection in varchar2
    );
```

This procedure creates preview data for a blueprint and stores this in APEX collections. Note: Can only be used with an active APEX session.

**Parameters**

- `p_table_name`: If `NULL`, all tables. If not `NULL`, only the specified table.
- `p_number_of_rows`: Number of rows to generate (max. 50).
- `p_data_collection`: Name of the APEX collection for data.
- `p_header_collection`: Name of the APEX collection for headers.

### `remove_blueprint (procedure)`

```plsql
procedure remove_blueprint
    (p_name                  in varchar2
    );
```

This procedure removes meta data associated with a blueprint.

### `remove_column (procedure)`

```plsql
procedure remove_column
    (p_blueprint             in varchar2,
     p_table_name            in varchar2,
     p_column_name           in varchar2
    );
```

This procedure removes a column from the blueprint table.

**Parameters**

- `p_table_name`: Name of table within blueprint.
- `p_column_name`: Name of column within table.

### `remove_data_source (procedure)`

```plsql
procedure remove_data_source
    (p_blueprint             in varchar2,
     p_name                  in varchar2
    );
```

This procedure removes meta data associated with the data source for given blueprint.

**Parameters**

- `p_name`: Data source to be removed from blueprint.

### `remove_table (procedure)`

```plsql
procedure remove_table
    (p_blueprint             in varchar2,
     p_table_name            in varchar2
    );
```

This procedure removes a table for the specified blueprint.

**Parameters**

- `p_table_name`: Table name to be removed from blueprint.

### `resequence_blueprint (procedure)`

```plsql
procedure resequence_blueprint (p_blueprint in varchar2,
                                p_offset    in number default c_default_seq_offset);
```

This procedure will re sequence all tables and columns within tables with gaps of `p_offset` (retaining their current order).

**Parameters**

- `p_offset`: The offset between gaps, e.g. 10, 100 or 1000.

### `stop_data_generation (procedure)`

```plsql
procedure stop_data_generation (p_blueprint in varchar2);
```

This procedure stops the current data generation process. It will only work within an APEX session. This procedure relies on an APEX collection which tracks progress, and reacts to stop instructions. The collection is named: `APEX$DG$<Blueprint name>` and…

### `update_blueprint (procedure)`

```plsql
procedure update_blueprint
   (p_name                  in varchar2,
    p_new_name              in varchar2 default null,
    p_display_name          in varchar2 default null,
    p_description           in varchar2 default null,
    p_lang                  in varchar2 default 'en',
    p_default_schema        in varchar2 default null
   );
```

This procedure updates the attributes of an existing blueprint.

**Parameters**

- `p_new_name`: The new name (rename). The name is upper-case and special characters removed.
- `p_display_name`: Friendly display name.
- `p_description`: Description of the blueprint.
- `p_lang`: Blueprint language determines values from built-in data sources. If the built-in data source has no records in this language, 'en' is used.
- `p_default_schema`: The default schema name for the blueprint.
