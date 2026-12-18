# APEX_UI_DEFAULT

Source: `core/wwv_flow_hint.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_HINT`.

This package is used to interact with the following tables: wwv_flow_hnt_table_info wwv_flow_hnt_column_info wwv_flow_hnt_column_dict wwv_flow_hnt_col_dict_syn This package can be used to better create meaningful forms…

Full package contracts: [APEX_UI_DEFAULT](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_UI_DEFAULT.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `ad_col_hint_exists (function)`

```plsql
function ad_col_hint_exists (
    p_sgid        in number,
    p_schema      in varchar2,
    p_table_name  in varchar2 )
    return boolean;
```

### `check_lov_issues (function)`

```plsql
function check_lov_issues (
    p_table_id in number )
    return varchar2;
```

### `check_schema_privs (procedure)`

```plsql
procedure check_schema_privs (
    p_schema     in varchar2 default g_schema,
    p_table_name in varchar2 default null );
```

### `check_table (function)`

```plsql
function check_table (
    p_schema      in varchar2,
    p_table_name  in varchar2 )
    return varchar2;
```

### `column_hint_exists (function)`

```plsql
function column_hint_exists (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return boolean;
```

### `create_column_hint (procedure)`

```plsql
procedure create_column_hint (
    p_column_id           in number   default null,
    p_table_id            in number   default null,
    p_column_name         in varchar2 default null,
    p_group_id            in number   default null,
    p_label               in varchar2 default null,
    p_help_text           in varchar2 default null,
    p_mask_form           in varchar2 default null,
    p_display_seq_form    in number   default null,
    p_display_in_form     in varchar2 default null,
    p_display_as_form     in varchar2 default null,
    p_attributes          in clob     default null,
    p_display_as_tab_form in varchar2 default null,
    p_display_seq_report  in number   default null,
    p_display_in_report   in varchar2 default null,
    p_display_as_report   in varchar2 default null,
    p_mask_report         in varchar2 default null,
    p_aggregate_by        in varchar2 default null,
    p_lov_query           in varchar2 default null,
    p_default_value       in varchar2 default null,
    p_required            in varchar2 default null,
    p_alignment           in varchar2 default null,
    p_display_width       in number   default null,
    p_max_width           in number   default null,
    p_height              in number   default null,
    p_group_by            in varchar2 default null,
    p_order_by_seq        in number   default null,
    p_order_by_asc_desc   in varchar2 default null,
    p_searchable          in varchar2 default null );
```

### `create_column_hint_priv (procedure)`

```plsql
procedure create_column_hint_priv (
    p_column_id           in number   default null,
    p_table_id            in number   default null,
    p_column_name         in varchar2 default null,
    p_group_id            in number   default null,
    p_label               in varchar2 default null,
    p_help_text           in varchar2 default null,
    p_mask_form           in varchar2 default null,
    p_display_seq_form    in number   default null,
    p_display_in_form     in varchar2 default null,
    p_display_as_form     in varchar2 default null,
    p_attributes          in clob     default null,
    p_form_attribute_01   in varchar2 default null,
    p_form_attribute_02   in varchar2 default null,
    p_form_attribute_03   in varchar2 default null,
    p_form_attribute_04   in varchar2 default null,
    p_form_attribute_05   in varchar2 default null,
    p_form_attribute_06   in varchar2 default null,
    p_form_attribute_07   in varchar2 default null,
    p_form_attribute_08   in varchar2 default null,
    p_form_attribute_09   in varchar2 default null,
    p_form_attribute_10   in varchar2 default null,
    p_form_attribute_11   in varchar2 default null,
    p_form_attribute_12   in varchar2 default null,
    p_form_attribute_13   in varchar2 default null,
    p_form_attribute_14   in varchar2 default null,
    p_form_attribute_15   in varchar2 default null,
    p_form_attribute_16   in varchar2 default null,
    p_form_attribute_17   in varchar2 default null,
    p_form_attribute_18   in varchar2 default null,
    p_form_attribute_19   in varchar2 default null,
    p_form_attribute_20   in varchar2 default null,
    p_form_attribute_21   in varchar2 default null,
    p_form_attribute_22   in varchar2 default null,
    p_form_attribute_23   in varchar2 default null,
    p_form_attribute_24   in varchar2 default null,
    p_form_attribute_25   in varchar2 default null,
    p_display_as_tab_form in varchar2 default null,
    p_display_seq_report  in number   default null,
    p_display_in_report   in varchar2 default null,
    p_display_as_report   in varchar2 default null,
    p_mask_report         in varchar2 default null,
    p_aggregate_by        in varchar2 default null,
    p_lov_query           in varchar2 default null,
    p_default_value       in varchar2 default null,
    p_required            in varchar2 default null,
    p_alignment           in varchar2 default null,
    p_display_width       in number   default null,
    p_max_width           in number   default null,
    p_height              in number   default null,
    p_group_by            in varchar2 default null,
    p_order_by_seq        in number   default null,
    p_order_by_asc_desc   in varchar2 default null,
    p_searchable          in varchar2 default null );
```

### `create_col_attribute (procedure)`

```plsql
procedure create_col_attribute (
    p_column_id             in number   default null,
    p_column_name           in varchar2 default null,
    p_label                 in varchar2 default null,
    p_help_text             in varchar2 default null,
    p_format_mask           in varchar2 default null,
    p_default_value         in varchar2 default null,
    p_form_format_mask      in varchar2 default null,
    p_form_display_width    in number   default null,
    p_form_display_height   in number   default null,
    p_form_data_type        in varchar2 default null,
    p_report_format_mask    in varchar2 default null,
    p_report_col_alignment  in varchar2 default null );
```

### `create_col_synonym (procedure)`

```plsql
procedure create_col_synonym (
    p_syn_id             in number   default null,
    p_column_id          in number   default null,
    p_syn_name           in varchar2 default null );
```

### `create_group (procedure)`

```plsql
procedure create_group (
    p_group_id             in number   default null,
    p_table_id             in number   default null,
    p_group_name           in varchar2 default null,
    p_description          in varchar2 default null,
    p_display_sequence     in number   default null );
```

### `create_group_priv (procedure)`

```plsql
procedure create_group_priv (
    p_group_id             in number   default null,
    p_table_id             in number   default null,
    p_group_name           in varchar2 default null,
    p_description          in varchar2 default null,
    p_display_sequence     in number   default null );
```

### `create_lov_data (procedure)`

```plsql
procedure create_lov_data (
    p_id                 in number      default null,
    p_column_id          in number      default null,
    p_lov_disp_sequence  in number      default null,
    p_lov_disp_value     in varchar2    default null,
    p_lov_return_value   in varchar2    default null );
```

### `create_lov_data_priv (procedure)`

```plsql
procedure create_lov_data_priv (
    p_id                 in number      default null,
    p_column_id          in number      default null,
    p_lov_disp_sequence  in number      default null,
    p_lov_disp_value     in varchar2    default null,
    p_lov_return_value   in varchar2    default null );
```

### `create_table_hint (procedure)`

```plsql
procedure create_table_hint (
    p_table_id             in number   default null,
    p_schema               in varchar2 default null,
    p_table_name           in varchar2 default null,
    p_form_region_title    in varchar2 default null,
    p_report_region_title  in varchar2 default null,
    p_description          in varchar2 default null );
```

### `create_table_hint_priv (procedure)`

```plsql
procedure create_table_hint_priv (
    p_table_id             in number   default null,
    p_schema               in varchar2 default null,
    p_table_name           in varchar2 default null,
    p_form_region_title    in varchar2 default null,
    p_report_region_title  in varchar2 default null,
    p_description          in varchar2 default null );
```

### `gen_lov_name (function)`

```plsql
function gen_lov_name (
    p_owner        in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2,
    p_sgid         in number,
    p_app_number   in number,
    p_page_number  in number )
    return varchar2;
```

### `get_ad_ui_defaults (procedure)`

```plsql
procedure get_ad_ui_defaults (
    p_sgid                in  number,
    p_column_name         in  varchar2 );
```

### `get_aggregate_by (function)`

```plsql
function get_aggregate_by (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return varchar2;
```

### `get_alignment (function)`

```plsql
function get_alignment (
    p_schema      in varchar2,
    p_table_name  in varchar2,
    p_column_name in varchar2 )
    return varchar2;
```

### `get_col_ui_defaults (procedure)`

```plsql
procedure get_col_ui_defaults (
    p_schema              in  varchar2,
    p_table_name          in  varchar2,
    p_column_name         in  varchar2 );
```

### `get_default_value (function)`

```plsql
function get_default_value (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return varchar2;
```

### `get_display_as_form (function)`

```plsql
function get_display_as_form (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return varchar2;
```

### `get_display_as_report (function)`

```plsql
function get_display_as_report (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return varchar2;
```

### `get_display_as_tab_form (function)`

```plsql
function get_display_as_tab_form (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return varchar2;
```

### `get_display_in_form (function)`

```plsql
function get_display_in_form (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return varchar2;
```

### `get_display_in_report (function)`

```plsql
function get_display_in_report (
    p_schema      in varchar2,
    p_table_name  in varchar2,
    p_column_name in varchar2 )
    return varchar2;
```

### `get_display_seq_form (function)`

```plsql
function get_display_seq_form (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2
    ) return number;
```

### `get_display_seq_report (function)`

```plsql
function get_display_seq_report (
    p_schema      in varchar2,
    p_table_name  in varchar2,
    p_column_name in varchar2 )
    return number;
```

### `get_display_width (function)`

```plsql
function get_display_width (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return number;
```

### `get_form_mask (function)`

```plsql
function get_form_mask (
    p_schema      in varchar2,
    p_table_name  in varchar2,
    p_column_name in varchar2 )
    return varchar2;
```

### `get_form_region_title (function)`

```plsql
function get_form_region_title (
    p_schema      in varchar2,
    p_table_name  in varchar2 )
    return varchar2;
```

### `get_group_by (function)`

```plsql
function get_group_by (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return varchar2;
```

### `get_height (function)`

```plsql
function get_height (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return number;
```

### `get_item_help (function)`

```plsql
function get_item_help (
    p_schema      in varchar2,
    p_table_name  in varchar2,
    p_column_name in varchar2 )
    return varchar2;
```

### `get_label (function)`

```plsql
function get_label (
    p_schema      in varchar2,
    p_table_name  in varchar2,
    p_column_name in varchar2
    ) return varchar2;
```

### `get_lov (procedure)`

```plsql
procedure get_lov (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2,
    p_lov_type     out varchar2,
    p_lov_query    out varchar2,
    p_column_id    out number );
```

### `get_lov_query (function)`

```plsql
function get_lov_query (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return varchar2;
```

### `get_max_width (function)`

```plsql
function get_max_width (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return number;
```

### `get_order_by_asc_desc (function)`

```plsql
function get_order_by_asc_desc (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return number;
```

sbk, 06/11/04 - column not used for 1.5 or 1.6

### `get_order_by_seq (function)`

```plsql
function get_order_by_seq (
    p_schema       in varchar2,
    p_table_name   in varchar2,
    p_column_name  in varchar2 )
    return number;
```

sbk, 06/11/04 - column not used for 1.5 or 1.6

### `get_region_title (function)`

```plsql
function get_region_title (
    p_schema      in varchar2,
    p_table_name  in varchar2 )
    return varchar2;
```

sbk, 06/11/04: This column is no longer used but function left in for now

### `get_report_mask (function)`

```plsql
function get_report_mask (
    p_schema      in varchar2,
    p_table_name  in varchar2,
    p_column_name in varchar2 )
    return varchar2;
```

### `get_report_region_title (function)`

```plsql
function get_report_region_title (
    p_schema      in varchar2,
    p_table_name  in varchar2 )
    return varchar2;
```

### `get_required (function)`

```plsql
function get_required (
    p_schema      in varchar2,
    p_table_name  in varchar2,
    p_column_name in varchar2 )
    return varchar2;
```

### `get_searchable (function)`

```plsql
function get_searchable (
    p_schema      in varchar2,
    p_table_name  in varchar2,
    p_column_name in varchar2 )
    return varchar2;
```

### `get_static_lov_string (function)`

```plsql
function get_static_lov_string (
    p_column_id   in number )
    return varchar2;
```

### `get_table_ui_defaults (procedure)`

```plsql
procedure get_table_ui_defaults (
    p_schema               in  varchar2,
    p_table_name           in  varchar2 );
```

### `insert_ad_from_cr (procedure)`

```plsql
procedure insert_ad_from_cr (
   p_application_id   in number,
   p_rc_id            in number,
   p_attr_to_include  in varchar2 );
```

### `insert_ad_from_ir (procedure)`

```plsql
procedure insert_ad_from_ir (
   p_application_id   in number,
   p_rc_id            in number,
   p_attr_to_include  in varchar2 );
```

### `insert_ad_from_items (procedure)`

```plsql
procedure insert_ad_from_items (
   p_application_id   in number,
   p_page_id          in number,
   p_item_id          in number,
   p_attr_to_include  in varchar2);
```

### `migrate (procedure)`

```plsql
procedure migrate (
   p_table_id   in number );
```

### `remove_column_hint (procedure)`

```plsql
procedure remove_column_hint (
    p_column_id  in number   default null );
```

### `remove_col_attribute (procedure)`

```plsql
procedure remove_col_attribute (
    p_column_id          in number   default null );
```

### `remove_col_attr_by_name (procedure)`

```plsql
procedure remove_col_attr_by_name (
    p_column_name        in varchar2   default null );
```

### `remove_col_synonym (procedure)`

```plsql
procedure remove_col_synonym (
    p_syn_id             in number   default null );
```

### `remove_col_syn_by_name (procedure)`

```plsql
procedure remove_col_syn_by_name (
    p_syn_name           in varchar2   default null );
```

### `remove_group (procedure)`

```plsql
procedure remove_group (
    p_group_id  in number  default null );
```

### `remove_hint (procedure)`

```plsql
procedure remove_hint (
    p_schema          in varchar2 default null,
    p_table_name      in varchar2 default null );
```

### `remove_hint_priv (procedure)`

```plsql
procedure remove_hint_priv (
    p_schema          in varchar2 default null,
    p_table_name      in varchar2 default null );
```

### `remove_lov_data (procedure)`

```plsql
procedure remove_lov_data (
    p_id  in number   default null );
```

### `remove_table_hint (procedure)`

```plsql
procedure remove_table_hint (
    p_table_id    in number   default null );
```

### `set_calling_version (procedure)`

```plsql
procedure set_calling_version(
    p_version in number );
```

Copyright (c) 2003, 2024, Oracle and/or its affiliates. NAME wwv_flow_hint.sql DESCRIPTION This package is used to interact with the following tables: wwv_flow_hnt_table_info wwv_flow_hnt_column_info wwv_flow_hnt_column_dict wwv_flow_hnt_col_dict_syn This…

### `synch_defaults_from_app (procedure)`

```plsql
procedure synch_defaults_from_app (
   p_application_id         in number,
   p_form_page_id           in number default null,
   p_report_page_id         in number default null,
   p_table_id               in number,
   p_attributes_to_synch    in varchar2 );
```

### `synch_hints (procedure)`

```plsql
procedure synch_hints (
    p_schema          in varchar2 default null,
    p_table_name      in varchar2 default null );
```

### `table_hint_exists (function)`

```plsql
function table_hint_exists (
    p_schema      in varchar2,
    p_table_name  in varchar2 )
    return boolean;
```

### `update_ad_from_cr (procedure)`

```plsql
procedure update_ad_from_cr (
   p_application_id   in number,
   p_rc_id            in number,
   p_column_id        in number,
   p_attr_to_include  in varchar2 );
```

### `update_ad_from_ir (procedure)`

```plsql
procedure update_ad_from_ir (
   p_application_id   in number,
   p_rc_id            in number,
   p_column_id        in number,
   p_attr_to_include  in varchar2 );
```

### `update_ad_from_items (procedure)`

```plsql
procedure update_ad_from_items (
   p_application_id   in number,
   p_page_id          in number,
   p_item_id          in number,
   p_column_id        in number,
   p_attr_to_include  in varchar2 );
```

### `update_column_hint (procedure)`

```plsql
procedure update_column_hint (
    p_column_id           in number   default null,
    p_table_id            in number   default null,
    p_column_name         in varchar2 default null,
    p_group_id            in number   default null,
    p_label               in varchar2 default null,
    p_help_text           in varchar2 default null,
    p_mask_form           in varchar2 default null,
    p_display_seq_form    in number   default null,
    p_display_in_form     in varchar2 default null,
    p_display_as_form     in varchar2 default null,
    p_display_as_tab_form in varchar2 default null,
    p_display_seq_report  in number   default null,
    p_display_in_report   in varchar2 default null,
    p_display_as_report   in varchar2 default null,
    p_mask_report         in varchar2 default null,
    p_aggregate_by        in varchar2 default null,
    p_lov_query           in varchar2 default null,
    p_default_value       in varchar2 default null,
    p_required            in varchar2 default null,
    p_alignment           in varchar2 default null,
    p_display_width       in number   default null,
    p_max_width           in number   default null,
    p_height              in number   default null,
    p_group_by            in varchar2 default null,
    p_order_by_seq        in number   default null,
    p_order_by_asc_desc   in varchar2 default null,
    p_searchable          in varchar2 default null );
```

### `update_col_attribute (procedure)`

```plsql
procedure update_col_attribute (
    p_column_id             in number   default null,
    p_column_name           in varchar2 default null,
    p_label                 in varchar2 default null,
    p_help_text             in varchar2 default null,
    p_format_mask           in varchar2 default null,
    p_default_value         in varchar2 default null,
    p_form_format_mask      in varchar2 default null,
    p_form_display_width    in number   default null,
    p_form_display_height   in number   default null,
    p_form_data_type        in varchar2 default null,
    p_report_format_mask    in varchar2 default null,
    p_report_col_alignment  in varchar2 default null );
```

### `update_col_synonym (procedure)`

```plsql
procedure update_col_synonym (
    p_syn_id             in number   default null,
    p_syn_name           in varchar2 default null );
```

### `update_cr_from_ad (procedure)`

```plsql
procedure update_cr_from_ad (
   p_application_id   in number,
   p_page_id          in number,
   p_region_id        in number,
   p_rc_id            in number,
   p_column_id        in number,
   p_attr_to_include  in varchar2 );
```

### `update_cr_ht_from_ad (procedure)`

```plsql
procedure update_cr_ht_from_ad (
   p_application_id   in number,
   p_page_id          in number,
   p_region_id        in number );
```

### `update_group (procedure)`

```plsql
procedure update_group (
    p_group_id             in number   default null,
    p_table_id             in number   default null,
    p_group_name           in varchar2 default null,
    p_description          in varchar2 default null,
    p_display_sequence     in number   default null );
```

### `update_ir_from_ad (procedure)`

```plsql
procedure update_ir_from_ad (
   p_application_id   in number,
   p_rc_id            in number,
   p_column_id        in number,
   p_attr_to_include  in varchar2 );
```

### `update_items_from_ad (procedure)`

```plsql
procedure update_items_from_ad (
   p_application_id   in number,
   p_page_id          in number,
   p_item_id          in number,
   p_column_id        in number,
   p_attr_to_include  in varchar2 );
```

### `update_lov_data (procedure)`

```plsql
procedure update_lov_data (
    p_id                 in number      default null,
    p_column_id          in number      default null,
    p_lov_disp_sequence  in number      default null,
    p_lov_disp_value     in varchar2    default null,
    p_lov_return_value   in varchar2    default null );
```

### `update_table_hint (procedure)`

```plsql
procedure update_table_hint (
    p_table_id             in number   default null,
    p_schema               in varchar2 default null,
    p_table_name           in varchar2 default null,
    p_form_region_title    in varchar2 default null,
    p_report_region_title  in varchar2 default null );
```
