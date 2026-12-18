# APEX_APPLICATION

Source: `core/flow.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW`.

The `APEX_APPLICATION` package is a PL/SQL package that implements the Oracle APEX rendering engine. You can use this package to take advantage of many global variables.

Full package contracts: [APEX_APPLICATION](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_APPLICATION.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `help (procedure)`

```plsql
procedure help (
    p_request              in varchar2 default null,
    p_flow_id              in varchar2 default null,
    p_flow_step_id         in varchar2 default null,
    p_show_item_help       in varchar2 default 'YES',
    p_show_regions         in varchar2 default 'YES',
    p_before_page_html     in varchar2 default '<p>',
    p_after_page_html      in varchar2 default null,
    p_before_region_html   in varchar2 default null,
    p_after_region_html    in varchar2 default '</td></tr></table></p>',
    p_before_prompt_html   in varchar2 default '<p><strong>',
    p_after_prompt_html    in varchar2 default '</strong></p>:&nbsp;',
    p_before_item_html     in varchar2 default null,
    p_after_item_html      in varchar2 default null
);
```

This function outputs page and item level help text as formatted HTML. You can also use it to customize how help information is displayed in your application.

**Parameters**

- `p_request`: Not used.
- `p_flow_id`: The application ID that contains the page or item level help you want to output.
- `p_flow_step_id`: The page ID that contains the page or item level help you want to display.
- `p_show_item_help`: Flag to determine if item level help is output. If this parameter is supplied, the value must be either 'YES' or 'NO'. The default value is 'YES'.
- `p_show_regions`: Flag to determine if region headers are output (for regions containing page items). If this parameter is supplied, the value must be either 'YES' or 'NO'. The default value is 'YES'.
- `p_before_page_html`: Use this parameter to include HTML between the page level help text and item level help text.
- `p_after_page_html`: Use this parameter to include HTML at the bottom of the output, after all other help.
- `p_before_region_html`: Use this parameter to include HTML before every region section. Note: This parameter is ignored if `p_show_regions` is set to 'NO'.
- `p_after_region_html`: Use this parameter to include HTML after every region section. Note: This parameter is ignored if `p_show_regions` is set to 'NO'.
- `p_before_prompt_html`: Use this parameter to include HTML before every item label for item level help. Note: This parameter is ignored if `p_show_item_help` is set to 'NO'.
- `p_after_prompt_html`: Use this parameter to include HTML after every item label for item level help. Note: This parameter is ignored if `p_show_item_help` is set to 'NO'.
- `p_before_item_html`: Use this parameter to include HTML before every item help text for item level help. Note: This parameter is ignored if `p_show_item_help` is set to 'NO'.
- `p_after_item_html`: Use this parameter to include HTML after every item help text for item level help. Note: This parameter is ignored if `p_show_item_help` is set to 'NO'.

**Example**

```plsql
APEX_APPLICATION.HELP(
p_flow_id            => :APP_ID,
p_flow_step_id       => :REQUEST,
p_before_region_html => '<p><br/><table class="u-info" width="100%"><tr><td><b>',
p_after_prompt_html  => '</b></p>&nbsp;&nbsp;'
);
```

### `stop_apex_engine (procedure)`

```plsql
procedure stop_apex_engine;
```

This procedure signals the Oracle APEX engine to stop further processing and immediately exit to avoid adding additional HTML code to the HTTP buffer. Note: This procedure raises the exception `APEX_APPLICATION.E_STOP_APEX_ENGINE` internally. You must raise that exception again if you use a WHEN OTHERS exception…

**Example**

```plsql
owa_util.redirect_url('http://oracleapex.com');
apex_application.stop_apex_engine;
```
