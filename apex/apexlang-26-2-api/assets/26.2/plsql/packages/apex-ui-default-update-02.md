# APEX_UI_DEFAULT_UPDATE routines, part 2

[API index](./apex-ui-default-update.md) · Source `core/apex_ui_default_update.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_UI_DEFAULT_UPDATE](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_UI_DEFAULT_UPDATE.html).

### `upd_table (procedure)`

```plsql
procedure upd_table (
    p_table_name            in varchar2,
    p_form_region_title     in varchar2 default null,
    p_report_region_title   in varchar2 default null
    );
```

If the provided table exists within the user's schema's table based User Interface Defaults, the form region title and report region title are updated to match those provided. Note: If `p_form_region_title` or `p_report_region_title` are set to `null%`, the value is nullified. If no value is passed in, that column is…

**Parameters**

- `p_table_name`: Name of table being updated.
- `p_form_region_title`: Region title used for forms.
- `p_report_region_title`: Region title used for reports and tabular forms.

**Example**

```plsql
begin
apex_ui_default_update.upd_table (
p_table_name          => 'EMP',
p_form_region_title   => 'Employee Details',
p_report_region_title => 'Employees' );
end;
```
