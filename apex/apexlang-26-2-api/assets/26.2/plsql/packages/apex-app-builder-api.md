# APEX_APP_BUILDER_API

Source: `core/wwv_flow_app_builder_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_APP_BUILDER_API`.

Interface to build and manage application components outside of APEX builder. This API is unsupported.

Full package contracts: [APEX_APP_BUILDER_API](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_APP_BUILDER_API.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `create_ir_page (procedure)`

```plsql
procedure create_ir_page (
    p_page_id               in number,
    p_user_interface_id     in number default null,
    p_sql_query             in varchar2,
    p_report_name           in varchar2,
    p_report_description    in varchar2 default null,
    p_columns               in t_ir_column_list,
    p_detail_link           in t_ir_detail_link default null,
    p_show_save_public      in boolean default false,
    p_show_subscription     in boolean default false,
    p_help_text             in varchar2 default null
    );
```

### `create_page_branch (procedure)`

```plsql
procedure create_page_branch (
    p_page_id              in number,
    p_sequence             in number,
    p_name                 in varchar2,
    p_type                 in varchar2,
    p_action               in varchar2,
    p_point                in varchar2,
    p_authorization_scheme in varchar2 default null);
```

### `create_page_button (procedure)`

```plsql
procedure create_page_button (
    p_page_id      in number,
    p_sequence     in number,
    p_region_id    in number,
    p_name         in varchar2,
    p_action       in varchar2,
    p_image        in varchar2 default null,
    p_image_alt    in varchar2 default null,
    p_position     in varchar2 default null,
    p_alignment    in varchar2 default null,
    p_redirect_url in varchar2 default null);
```

### `create_page_computation (procedure)`

```plsql
procedure create_page_computation (
    p_page_id     in number,
    p_sequence    in number,
    p_item_name   in varchar2,
    p_point       in varchar2,
    p_type        in varchar2,
    p_computation in varchar2);
```

### `create_page_process (procedure)`

```plsql
procedure create_page_process (
    p_page_id  in number,
    p_sequence in number,
    p_name     in varchar2,
    p_point    in varchar2,
    p_type     in varchar2,
    p_sql      in varchar2);
```

### `delete_page (procedure)`

```plsql
procedure delete_page (
    p_page_id in number);
```

### `delete_page_item (procedure)`

```plsql
procedure delete_page_item (
    p_page_id   in number,
    p_item_id   in number );
```

### `delete_region (procedure)`

```plsql
procedure delete_region (
    p_page_id   in number,
    p_region_id in number );
```

### `edit_cr_column (procedure)`

```plsql
procedure edit_cr_column (
    p_page_id                 in number,
    p_region_id               in number,
    p_column_alias            in varchar2,
    p_column_label            in varchar2,
    p_heading_alignment       in varchar2 default null,
    p_display_as              in varchar2 default 'ESCAPE_SC',
    p_inline_lov              in varchar2 default null,
    p_display_when_cond_type  in varchar2 default null,
    p_display_when_condition  in varchar2 default null,
    p_display_when_condition2 in varchar2 default null
    );
```

### `edit_ir_column (procedure)`

```plsql
procedure edit_ir_column (
    p_id                      in number,
    p_page_id                 in number,
    p_interactive_report_id   in number,
    p_display_order           in number   default null,
    p_column_label            in varchar2 default null,
    p_display_in_default_rpt  in varchar2 default null,
    p_heading_alignment       in varchar2 default null,
    p_allow_sorting           in varchar2 default null,
    p_allow_filtering         in varchar2 default null,
    p_allow_highlighting      in varchar2 default null,
    p_allow_ctrl_breaks       in varchar2 default null,
    p_allow_aggregations      in varchar2 default null,
    p_allow_computations      in varchar2 default null,
    p_allow_charting          in varchar2 default null,
    p_allow_group_by          in varchar2 default null,
    p_allow_hide              in varchar2 default null,
    p_display_text_as         in varchar2 default 'ESCAPE_SC',
    p_rpt_show_filter_lov     in varchar2 default null,
    p_rpt_lov                 in varchar2 default null,
    p_format_mask             in varchar2 default null,
    p_column_link             in varchar2 default null,
    p_column_linktext         in varchar2 default null,
    p_column_link_attr        in varchar2 default null,
    p_display_condition_type  in varchar2 default null,
    p_display_condition       in varchar2 default null,
    p_display_condition2      in varchar2 default null
    );
```

### `edit_ir_default_rpt (procedure)`

```plsql
procedure edit_ir_default_rpt (
    p_interactive_report_id      in number,
    p_page_id                    in number,
    p_region_id                  in number,
    p_report_columns             in varchar2,
    p_sort_col1                  in varchar2 default null,
    p_sort_dir1                  in varchar2 default null,
    p_sort_null1                 in varchar2 default null,
    p_sort_col2                  in varchar2 default null,
    p_sort_dir2                  in varchar2 default null,
    p_sort_null2                 in varchar2 default null,
    p_sort_col3                  in varchar2 default null,
    p_sort_dir3                  in varchar2 default null,
    p_sort_null3                 in varchar2 default null,
    p_sort_col4                  in varchar2 default null,
    p_sort_dir4                  in varchar2 default null,
    p_sort_null4                 in varchar2 default null,
    p_sort_col5                  in varchar2 default null,
    p_sort_dir5                  in varchar2 default null,
    p_sort_null5                 in varchar2 default null,
    p_sort_col6                  in varchar2 default null,
    p_sort_dir6                  in varchar2 default null,
    p_sort_null6                 in varchar2 default null
    );
```

### `edit_ir_query (procedure)`

```plsql
procedure edit_ir_query (
    p_interactive_report_id      in number,
    p_page_id                    in number,
    p_region_id                  in number,
    p_sql_query                  in varchar2
    );
```

### `edit_page_item (procedure)`

```plsql
procedure edit_page_item (
    p_page_id              in number,
    p_item_name            in varchar2,
    p_item_type            in t_item_type default null,
    p_display_sequence     in number      default null,
    p_region_id            in number      default null,
    p_is_required          in boolean     default false,
    p_item_label           in varchar2    default null,
    p_label_template_id    in number      default null,
    p_width                in number      default null,
    p_height               in number      default null,
    p_format_mask          in varchar2    default null,
    p_display_new_row      in boolean     default true,
    p_static_default_value in varchar2    default null,
    p_lov                  in varchar2    default null,
    p_lov_display_extra    in boolean     default true,
    p_lov_display_null     in boolean     default true,
    p_lov_null_text        in varchar2    default null,
    p_lov_null_value       in varchar2    default null,
    p_lov_columns          in number      default null,
    p_help_text            in varchar2    default null );
```

### `get_ir_column_diff (procedure)`

```plsql
procedure get_ir_column_diff (
    p_interactive_report_id in number,
    p_sql_query             in varchar2,
    p_removed_columns       out wwv_flow_global.vc_arr2,
    p_new_columns           out wwv_flow_global.vc_arr2);
```

### `ir_query_changed (function)`

```plsql
function ir_query_changed (
    p_interactive_report_id  in number,
    p_new_query              in varchar2
    ) return boolean;
```

### `minimum_free_page (function)`

```plsql
function minimum_free_page (
    p_start_page in number default 1)
    return number;
```

### `set_application_id (procedure)`

```plsql
procedure set_application_id (
    p_application_id in number);
```

### `set_current_theme_style (procedure)`

```plsql
procedure set_current_theme_style (
    p_theme_number   in number,
    p_theme_style_id in number
    );
```
