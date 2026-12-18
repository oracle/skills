# APEX_UI_DEFAULT_UPDATE routines, part 1

[API index](./apex-ui-default-update.md) · Source `core/apex_ui_default_update.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_UI_DEFAULT_UPDATE](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_UI_DEFAULT_UPDATE.html).

### `add_ad_column (procedure)`

```plsql
procedure add_ad_column (
    p_column_name           in  varchar2,
    p_label                 in  varchar2  default null,
    p_help_text             in  varchar2  default null,
    p_format_mask           in  varchar2  default null,
    p_default_value         in  varchar2  default null,
    p_form_format_mask      in  varchar2  default null,
    p_form_display_width    in  number    default null,
    p_form_display_height   in  number    default null,
    p_form_data_type        in  varchar2  default null,
    p_report_format_mask    in  varchar2  default null,
    p_report_col_alignment  in  varchar2  default null,
    p_syn_name1             in  varchar2  default null,
    p_syn_name2             in  varchar2  default null,
    p_syn_name3             in  varchar2  default null
    );
```

Adds a User Interface Default Attribute Dictionary entry with the provided definition. Up to three synonyms can be provided during the creation. Additional synonyms can be added post-creation using `APEX_UI_DEFAULT_UPDATE.ADD_AD_SYNONYM`. Synonyms share the…

**Parameters**

- `p_column_name`: Name of column to be created.
- `p_label`: Used for item label and report column heading.
- `p_help_text`: Used for help text for items and interactive report columns.
- `p_format_mask`: Used as the format mask for items and report columns. Can be overwritten by report for form specific format masks.
- `p_default_value`: Used as the default value for items.
- `p_form_format_mask`: If provided, used as the format mask for items, overriding any value for the general format mask.
- `p_form_display_width`: Used as the width of any items using this Attribute Definition.
- `p_form_display_height`: Used as the height of any items using this Attribute Definition (only used by item types such as text areas and shuttles).
- `p_form_data_type`: Used as the data type for items (results in an automatic validation). Valid values are `VARCHAR`, `NUMBER` and `DATE`.
- `p_report_format_mask`: If provided, used as the format mask for report columns, overriding any value for the general format mask.
- `p_report_col_alignment`: Used as the alignment for report column data (for example, number are usually right justified). Valid values are `LEFT`, `CENTER`, and `RIGHT`.
- `p_syn_name1`: Name of the synonym to be created along with this column. For more than 3, use `APEX_UI_DEFAULT_UPDATE.ADD_AD_SYNONYM`.
- `p_syn_name2`: Name of the synonym to be created along with this column. For more than 3, use `APEX_UI_DEFAULT_UPDATE.ADD_AD_SYNONYM`.
- `p_syn_name3`: Name of the synonym to be created along with this column. For more than 3, use `APEX_UI_DEFAULT_UPDATE.ADD_AD_SYNONYM`.

### `add_ad_synonym (procedure)`

```plsql
procedure add_ad_synonym (
   p_column_name        in varchar2,
   p_syn_name           in varchar2
   );
```

If the column name is found within the User Interface Default Attribute Dictionary, the synonym provided is created and associated with that column. Synonyms share the column definition of their base column.

**Parameters**

- `p_column_name`: Name of column with the Attribute Dictionary that the synonym is being created for.
- `p_syn_name`: Name of the synonym to be created.

**Example**

```plsql
begin
apex_ui_default_update.add_ad_synonym (
p_column_name => 'CREATED_BY',
p_syn_name    => 'CREATED_BY_USER' );
end;
```

### `del_ad_column (procedure)`

```plsql
procedure del_ad_column (
    p_column_name           in varchar2
    );
```

If the column name is found within the User Interface Default Attribute Dictionary, the column, along with any associated synonyms, is deleted.

**Parameters**

- `p_column_name`: Name of column to be deleted.

**Example**

```plsql
begin
apex_ui_default_update.del_ad_column (
p_column_name => 'CREATED_BY' );
end;
```

### `del_ad_synonym (procedure)`

```plsql
procedure del_ad_synonym (
    p_syn_name           in varchar2
    );
```

If the synonym name is found within the User Interface Default Attribute Dictionary, the synonym name is deleted.

**Parameters**

- `p_syn_name`: Name of synonym to be deleted.

**Example**

```plsql
begin
apex_ui_default_update.del_ad_synonym (
p_syn_name    => 'CREATED_BY_USER' );
end;
```

### `del_column (procedure)`

```plsql
procedure del_column (
   p_table_name             in varchar2,
   p_column_name            in varchar2
   );
```

If the provided table and column exists within the user's schema's table based User Interface Defaults, the UI Defaults for it are deleted.

**Parameters**

- `p_table_name`: Name of the table whose column's UI Defaults are to be deleted.
- `p_column_name`: Name of the column whose UI Defaults are to be deleted.

**Example**

```plsql
begin
apex_ui_default_update.del_column (
p_table_name  => 'EMP',
p_column_name => 'CREATED_BY' );
end;
```

### `del_group (procedure)`

```plsql
procedure del_group (
   p_table_name            in varchar2,
   p_group_name            in varchar2
   );
```

If the provided table and group exists within the user's schema's table based User Interface Defaults, the UI Defaults for it are deleted and any column within the table that references that group has the `group_id` set to `NULL`.

**Parameters**

- `p_table_name`: Name of table whose group UI Defaults are to be deleted.
- `p_group_name`: Name of group whose UI Defaults are to be deleted.

**Example**

```plsql
begin
apex_ui_default_update.del_group (
p_table_name => 'EMP',
p_group_name => 'AUDIT_INFO' );
end;
```

### `del_table (procedure)`

```plsql
procedure del_table (
   p_table_name            in varchar2
   );
```

If the provided table exists within the user's schema's table based User Interface Defaults, the UI Defaults for it is deleted. This includes the deletion of any groups defined for the table and all the columns associated with the table.

**Parameters**

- `p_table_name`: Table name.

**Example**

```plsql
begin
apex_ui_default_update.del_table (
p_table_name => 'EMP' );
end;
```

### `synch_table (procedure)`

```plsql
procedure synch_table (
    p_table_name            in varchar2
    );
```

If the Table Based User Interface Defaults for the table do not already exist within the user's schema, they are defaulted. If they do exist, they are synchronized, meaning, the columns in the table is matched against the column in the UI Defaults Table…

**Parameters**

- `p_table_name`: Table name.

**Example**

```plsql
begin
apex_ui_default_update.synch_table (
p_table_name => 'EMP' );
end;
```

### `upd_ad_column (procedure)`

```plsql
procedure upd_ad_column (
    p_column_name           in varchar2,
    p_new_column_name       in varchar2  default null,
    p_label                 in varchar2  default null,
    p_help_text             in varchar2  default null,
    p_format_mask           in varchar2  default null,
    p_default_value         in varchar2  default null,
    p_form_format_mask      in varchar2  default null,
    p_form_display_width    in varchar2  default null,
    p_form_display_height   in varchar2  default null,
    p_form_data_type        in varchar2  default null,
    p_report_format_mask    in varchar2  default null,
    p_report_col_alignment  in varchar2  default null
    );
```

If the column name is found within the User Interface Default Attribute Dictionary, the column entry is updated using the provided parameters. Note: If `p_label` through `p_report_col_alignment` are set to `null%`, the value is nullified. If no value is passed in, that column is not updated.

**Parameters**

- `p_column_name`: Name of column to be updated.
- `p_new_column_name`: New name for column, if column is being renamed.
- `p_label`: Used for item label and report column heading.
- `p_help_text`: Used for help text for items and interactive report columns.
- `p_format_mask`: Used as the format mask for items and report columns. Can be overwritten by report for form specific format masks.
- `p_default_value`: Used as the default value for items.
- `p_form_format_mask`: If provided, used as the format mask for items, overriding any value for the general format mask.
- `p_form_display_width`: Used as the width of any items using this Attribute Definition.
- `p_form_display_height`: Used as the height of any items using this Attribute Definition (only used by item types such as text areas and shuttles).
- `p_form_data_type`: Used as the data type for items (results in an automatic validation). Valid values are `VARCHAR`, `NUMBER` and `DATE`.
- `p_report_format_mask`: If provided, used as the format mask for report columns, overriding any value for the general format mask.
- `p_report_col_alignment`: Used as the alignment for report column data (for example, number are usually right justified). Valid values are `LEFT`, `CENTER`, and `RIGHT`.

**Example**

```plsql
begin
apex_ui_default_update.upd_ad_column (
p_column_name      => 'CREATED_BY',
p_form_format_mask => 'null%');
end;
```

### `upd_ad_synonym (procedure)`

```plsql
procedure upd_ad_synonym (
    p_syn_name           in varchar2,
    p_new_syn_name       in varchar2  default null
    );
```

If the synonym name is found within the User Interface Default Attribute Dictionary, the synonym name is updated.

**Parameters**

- `p_syn_name`: Name of the synonym to be updated.
- `p_new_syn_name`: New name for the synonym.

**Example**

```plsql
begin
apex_ui_default_update.upd_ad_synonym (
p_syn_name     => 'CREATED_BY_USER',
p_new_syn_name => 'USER_CREATED_BY');
end;
```

### `upd_column (procedure)`

```plsql
procedure upd_column (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_group_id              in varchar2  default null,
    p_label                 in varchar2  default null,
    p_help_text             in varchar2  default null,
    p_display_in_form       in varchar2  default null,
    p_display_seq_form      in varchar2  default null,
    p_mask_form             in varchar2  default null,
    p_default_value         in varchar2  default null,
    p_required              in varchar2  default null,
    p_display_width         in varchar2  default null,
    p_max_width             in varchar2  default null,
    p_height                in varchar2  default null,
    p_display_in_report     in varchar2  default null,
    p_display_seq_report    in varchar2  default null,
    p_mask_report           in varchar2  default null,
    p_alignment             in varchar2  default null
    );
```

If the provided table and column exists within the user's schema's table based User Interface Defaults, the provided parameters are updated. Note: If `p_group_id` through `p_alignment` are set to `null%`, the value is nullified. If no value is passed in, that column is not updated.

**Parameters**

- `p_table_name`: Name of table whose column's UI Defaults are being updated.
- `p_column_name`: Name of column whose UI Defaults are being updated.
- `p_group_id`: ID of group to be associated with the column.
- `p_label`: When creating a form against this table or view, this is used as the label for the item if this column is included. When creating a report or tabular form, this is used as the column heading if this column is included.
- `p_help_text`: When creating a form against this table or view, this becomes the help text for the resulting item.
- `p_display_in_form`: When creating a form against this table or view, this determines whether this column is displayed in the resulting form page. Valid values are `Y` and `N`.
- `p_display_seq_form`: When creating a form against this table or view, this determines the sequence in which the columns are displayed in the resulting form page.
- `p_mask_form`: When creating a form against this table or view, this specifies the mask that is applied to the item, such as `999-99-9999`. This is not used for character based items.
- `p_default_value`: When creating a form against this table or view, this specifies the default value for the item resulting from this column.
- `p_required`: When creating a form against this table or view, this specifies to generate a validation in which the resulting item must be `NOT NULL`. Valid values are `Y` and `N`.
- `p_display_width`: When creating a form against this table or view, this specifies the display width of the item resulting from this column.
- `p_max_width`: When creating a form against this table or view, this specifies the maximum string length that a user is allowed to enter in the item resulting from this column.
- `p_height`: When creating a form against this table or view, this specifies the display height of the item resulting from this column.
- `p_display_in_report`: When creating a report against this table or view, this determines whether this column is displayed in the resulting report. Valid values are `Y` and `N`.
- `p_display_seq_report`: When creating a report against this table or view, this determines the sequence in which the columns are displayed in the resulting report.
- `p_mask_report`: When creating a report against this table or view, this specifies the mask that is applied against the data, such as `999-99-9999`. This is not used for character based items.
- `p_alignment`: When creating a report against this table or view, this determines the alignment for the resulting report column. Valid values are `L` for Left, `C` for Center, and `R` for Right.

**Example**

```plsql
begin
apex_ui_default_update.upd_column (
p_table_name    => 'EMP',
p_column_name   => 'DEPT_NO',
p_group_id      => 'null%' );
end;
```

### `upd_display_in_form (procedure)`

```plsql
procedure upd_display_in_form (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_display_in_form       in varchar2
    );
```

This procedure sets the display in form user interface defaults. This user interface default is used by wizards when you select to create a form based upon the table. It controls whether the column is included by default or not.

**Parameters**

- `p_table_name`: Table name.
- `p_column_name`: Column name.
- `p_display_in_form`: Determines whether to display in the form by default, valid values are `Y` and `N`.

**Example**

```plsql
begin
apex_ui_default_update.upd_display_in_form(
p_table_name      => 'DEPT',
p_column_name     => 'DEPTNO',
p_display_in_form => 'N');
end;
```

### `upd_display_in_report (procedure)`

```plsql
procedure upd_display_in_report (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_display_in_report     in varchar2
    );
```

This procedure sets the display in report user interface defaults. This user interface default is used by wizards when you select to create a report based upon the table and controls whether the column is included by default or not.

**Parameters**

- `p_table_name`: Table name.
- `p_column_name`: Column name.
- `p_display_in_report`: Determines whether to display in the report by default, valid values are `Y` and `N`.

**Example**

```plsql
begin
apex_ui_default_update.upd_display_in_report(
p_table_name        => 'DEPT',
p_column_name       => 'DEPTNO',
p_display_in_report => 'N');
end;
```

### `upd_form_region_title (procedure)`

```plsql
procedure upd_form_region_title (
    p_table_name            in varchar2,
    p_form_region_title     in varchar2 default null
    );
```

Copyright(c) 2008, 2025, Oracle and/or its affiliates. Filename: apex_ui_default_update.sql The `APEX_UI_DEFAULT_UPDATE` package provides procedures to access user interface defaults from within SQL Developer or SQLcl. You can use this package to set the… Note: Because UI Defaults are schema specific, there is no…

**Parameters**

- `p_table_name`: Table name.
- `p_form_region_title`: Desired form region title.

**Example**

```plsql
begin
apex_ui_default_update.upd_form_region_title (
p_table_name         => 'DEPT',
p_form_region_title  => 'Department Details');
end;
```

### `upd_group (procedure)`

```plsql
procedure upd_group (
    p_table_name            in varchar2,
    p_group_name            in varchar2,
    p_new_group_name        in varchar2 default null,
    p_description           in varchar2 default null,
    p_display_sequence      in varchar2 default null
    );
```

If the provided table and group exist within the user's schema's table based User Interface Defaults, the group name, description and display sequence of the group are updated. Note: If `p_description` or `p_display_sequence` are set to `null%`, the value is nullified. If no value is passed in, that column is not…

**Parameters**

- `p_table_name`: Name of table whose group is being updated.
- `p_group_name`: Group being updated.
- `p_new_group_name`: New name for group, if group is being renamed.
- `p_description`: Description of group.
- `p_display_sequence`: Display sequence of group.

**Example**

```plsql
begin
apex_ui_default_update.upd_group (
p_table_name  => 'EMP',
p_group_name  => 'AUDIT_INFO',
p_description => 'Audit columns' );
end;
```

### `upd_item_display_height (procedure)`

```plsql
procedure upd_item_display_height (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_display_height        in number
    );
```

This procedure sets the item display height user interface default. This user interface default is used by wizards when you select to create a form based upon the table and include the specified column. Display height controls if the item is a text box or a…

**Parameters**

- `p_table_name`: Table name.
- `p_column_name`: Column name.
- `p_display_height`: Display height of any items created based upon this column.

**Example**

```plsql
begin
apex_ui_default_update.upd_item_display_height(
p_table_name    => 'DEPT',
p_column_name   => 'DNAME',
p_display_width => 3);
end;
```

### `upd_item_display_width (procedure)`

```plsql
procedure upd_item_display_width (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_display_width         in number
    );
```

This procedure sets the item display width user interface default. This user interface default is used by wizards when you select to create a form based upon the table and include the specified column.

**Parameters**

- `p_table_name`: Table name.
- `p_column_name`: Column name.
- `p_display_width`: Display width of any items created based upon this column.

**Example**

```plsql
begin
apex_ui_default_update.upd_item_display_width(
p_table_name    => 'DEPT',
p_column_name   => 'DEPTNO',
p_display_width => 5);
end;
```

### `upd_item_format_mask (procedure)`

```plsql
procedure upd_item_format_mask (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_format_mask           in varchar2 default null
    );
```

The `UPD_ITEM_FORMAT_MASK` procedure sets the item format mask user interface default. This user interface default is used by wizards when you select to create a form based upon the table and include the specified column. Item format mask is typically used…

**Parameters**

- `p_table_name`: Table name.
- `p_column_name`: Column name.
- `p_format_mask`: Format mask to be associated with the column.CURSOR

**Example**

```plsql
apex_ui_default_update.upd_item_format_mask(
p_table_name => 'EMP',
p_column_name => 'HIREDATE',
p_format_mask=> 'DD-MON-YYYY');
end;
```

### `upd_item_help (procedure)`

```plsql
procedure upd_item_help (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_help_text             in varchar2 default null
    );
```

This procedure updates the help text for the specified table and column. This user interface default is used when you create a form based upon the table and select to include the specified column.

**Parameters**

- `p_table_name`: Table name.
- `p_column_name`: Column name.
- `p_help_text`: Desired help text.

**Example**

```plsql
begin
apex_ui_default_update.upd_item_help(
p_table_name  => 'DEPT',
p_column_name => 'DEPTNO',
p_help_text   => 'The number assigned to the department.');
end;
```

### `upd_label (procedure)`

```plsql
procedure upd_label (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_label                 in varchar2 default null
    );
```

This procedure sets the label used for items. This user interface default is used when you create a form or report based on the specified table and include a specific column.

**Parameters**

- `p_table_name`: Table name.
- `p_column_name`: Column name.
- `p_label`: Desired item label.

**Example**

```plsql
begin
apex_ui_default_update.upd_label(
p_table_name  => 'DEPT',
p_column_name => 'DEPTNO',
p_label       => 'Department Number');
end;
```

### `upd_report_alignment (procedure)`

```plsql
procedure upd_report_alignment (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_report_alignment      in varchar2
    );
```

The `UPD_REPORT_ALIGNMENT` procedure sets the report alignment user interface default. This user interface default is used by wizards when you select to create a report based upon the table and include the specified column and determines if the report column…

**Parameters**

- `p_table_name`: Table name.
- `p_column_name`: Column name.
- `p_report_alignment`: Defines the alignment of the column in a report. Valid values are `L` (left), `C` (center) and `R` (right).

**Example**

```plsql
begin
apex_ui_default_update.upd_report_alignment(
p_table_name       => 'DEPT',
p_column_name      => 'DEPTNO',
p_report_alignment => 'R');
end;
```

### `upd_report_format_mask (procedure)`

```plsql
procedure upd_report_format_mask (
    p_table_name            in varchar2,
    p_column_name           in varchar2,
    p_format_mask           in varchar2 default null
    );
```

The `UPD_REPORT_FORMAT_MASK` procedure sets the report format mask user interface default. This user interface default is used by wizards when you select to create a report based upon the table and include the specified column. Report format mask is…

**Parameters**

- `p_table_name`: Table name.
- `p_column_name`: Column name.
- `p_format_mask`: Format mask to be associated with the column whenever it is included in a report.

**Example**

```plsql
apex_ui_default_update.upd_report_format_mask(
p_table_name => 'EMP',
p_column_name => 'HIREDATE',
p_format_mask=> 'DD-MON-YYYY');
end;
```

### `upd_report_region_title (procedure)`

```plsql
procedure upd_report_region_title (
    p_table_name            in varchar2,
    p_report_region_title   in varchar2 default null
    );
```

This procedure sets the Report Region Title. User interface defaults are used in wizards when a report is created on a table.

**Parameters**

- `p_table_name`: Table name.
- `p_report_region_title`: Desired report region title.

**Example**

```plsql
begin
apex_ui_default_update.upd_report_region_title (
p_table_name            => 'DEPT',
p_report_region_title   => 'Departments');
end;
```
