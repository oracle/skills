# APEX_DG_DATA_GEN routines, part 2

[API index](./apex-dg-data-gen.md) · Source `core/wwv_dg_data_gen_api.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_DG_DATA_GEN](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_DG_DATA_GEN.html).

### `update_column (procedure)`

```plsql
procedure update_column
    (p_blueprint             in varchar2,
     p_table_name            in varchar2,
     p_column_name           in varchar2,
     p_new_column_name       in varchar2 default null,
     p_sequence              in pls_integer,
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
     p_percent_blank         in number default 0
    );
```

This procedure updates an existing column in a blueprint table.

**Parameters**

- `p_sequence`: 1 for first column, 2 for second etc.
- `p_table_name`: Table name as known to blueprint. Checks exact case first, then checks upper-case.
- `p_column_name`: Name of the column.
- `p_new_column_name`: New name of column (rename).
- `p_preserve_case`: Defaults to 'N' which forces `p_new_column_name` to upper-case, if 'Y' preserves casing of `p_new_column_name`.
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
- `p_ds_preserve_case`: If `p_data_source_type` in (`DATA_SOURCE`. `BLUEPRINT`) and `p_ds_preserve_case = 'N' then the data source will be upper-case to match an upper-case `table_name.column_name`.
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
- `p_percent_blank`: 0-100. This is applied prior to all formulas. Hence, if this column is referenced in a formula, the formula will have a blank when appropriate. A formula on this column, however, may cause the column to not be blank.

### `update_data_source (procedure)`

```plsql
procedure update_data_source
    (p_blueprint             in varchar2,
     p_name                  in varchar2,
     p_new_name              in varchar2 default null,
     p_data_source_type      in varchar2,
     p_table                 in varchar2 default null,
     p_preserve_case         in varchar2 default 'N',
     p_sql_query             in varchar2 default null,
     p_where_clause          in varchar2 default null,
     p_inline_data           in clob     default null,
     p_order_by_column       in varchar2 default null
    );
```

This procedure updates an existing data source which identifies a table or query from which you can source data values.

**Parameters**

- `p_name`: Name of a data source. Name is upper-case and must be 26 characters or less.
- `p_new_name`: New name of a data source (rename). Name is upper-case and must be 26 characters or less.
- `p_data_source_type`: `TABLE`, `SQL_QUERY`.
- `p_table`: For source type equals `TABLE`. Typically this will match `p_name`.
- `p_preserve_case`: Defaults to 'N' which forces `p_table_name` to upper-case, if 'Y' preserves casing of `p_table`.
- `p_sql_query`: For `p_data_source_type` equals `SQL_QUERY`.
- `p_where_clause`: For `p_data_source_type` equals `TABLE`, this adds the `WHERE` clause. Do not include `WHERE` keyword. E.g. `deptno <= 20`.
- `p_inline_data`: This will be used for `p_data_source_type JSON_DATA`.
- `p_order_by_column`: Not used.

### `update_table (procedure)`

```plsql
procedure update_table
    (p_blueprint             in varchar2,
     p_table_name            in varchar2,
     p_new_table_name        in varchar2 default null,
     p_sequence              in pls_integer,
     p_preserve_case         in varchar2 default 'N',
     p_display_name          in varchar2 default null,
     p_singular_name         in varchar2 default null,
     p_plural_name           in varchar2 default null,
     p_rows                  in number default 0,
     p_max_rows              in number default null
    );
```

This procedure updates the attributes for a blueprint table. The logical key is `p_blueprint` and `p_table_name`.

**Parameters**

- `p_table_name`: Name of table that can exist or not exist.
- `p_new_table_name`: New table name (rename).
- `p_sequence`: 1 for first table, 2 for second etc.
- `p_preserve_case`: Defaults to 'N' which forces `p_new_table_name` to upper-case, if 'Y' preserves casing of `p_new_table_name`.
- `p_display_name`: Friendly display name.
- `p_singular_name`: Singular friendly name.
- `p_plural_name`: Plural friendly name.
- `p_rows`: Number of rows to generate for this table.
- `p_max_rows`: If `NULL` then `p_rows` determines the number of rows, else random rows between `p_rows` and `p_max_rows` will be used when generating output.

### `validate_blueprint (procedure)`

```plsql
procedure validate_blueprint
    (p_blueprint          in     varchar2,
     p_format             in     varchar2,
     p_errors             out    clob
    );
```

This procedure validates the blueprint by checking the validity of the generated SQL.

**Parameters**

- `p_format`: `CSV, SQL INSERT, JSON, PRETTY JSON, INSERT INTO, FAST INSERT INTO`.
- `p_errors`: `CLOB` holds error output.

### `validate_instance_setting (procedure)`

```plsql
procedure validate_instance_setting
    (p_json    in         clob,
     p_valid   out nocopy varchar2,
     p_message out nocopy clob
    );
```

This procedure will validate appropriate instance settings (table, column, generation level).

**Parameters**

- `p_valid`: Out parameter to identify whether settings are valid.
- `p_message`: Out parameter with a detailed message.
