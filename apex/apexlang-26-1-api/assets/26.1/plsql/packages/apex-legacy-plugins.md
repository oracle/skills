# APEX_LEGACY_PLUGINS

Source: `core/wwv_flow_legacy_plugins.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_LEGACY_PLUGINS`.

Full package contracts: [APEX_LEGACY_PLUGINS](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_LEGACY_PLUGINS.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `render_html_chart (function)`

```plsql
function render_html_chart (
    p_region              in wwv_flow_plugin_api.t_region,
    p_plugin              in wwv_flow_plugin_api.t_plugin,
    p_is_printer_friendly in boolean )
    return wwv_flow_plugin_api.t_region_render_result;
```

REGION PLUG-INs Renders the HTML Chart region.

### `show_html_chart (procedure)`

```plsql
procedure show_html_chart(
    p_cursor              in integer      default null,
    p_chart_type          in varchar2     default 'HBAR',
    p_bar_image           in varchar2     default 'MULTI',
    p_chart_title         in varchar2     default null,
    p_axis                in varchar2     default 'ZERO',
    p_scale               in number       default 300,
    p_bar_width           in number       default 40,
    p_bar_height          in number       default 20,
    p_num_mask            in varchar2     default '999,999,999,999,999,999,999,999,999,999,999,999,999',
    p_font_size           in varchar2     default '-2',
    p_font_color          in varchar2     default null,
    p_font_face           in varchar2     default null,
    p_max_rows            in number       default 2000,
    p_min_row             in number       default 1,
    p_show_summary        in varchar2     default null,
    p_image_prefix        in varchar2     default nvl(wwv_flow.g_image_prefix,'/'||'i/'),
    p_use_flow_pagination in varchar2     default 'YES' );
```

Show the HTML Chart region.
