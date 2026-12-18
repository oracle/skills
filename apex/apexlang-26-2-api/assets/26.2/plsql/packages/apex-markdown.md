# APEX_MARKDOWN

Source: `core/wwv_flow_markdown.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_MARKDOWN`.

Full package contracts: [APEX_MARKDOWN](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_MARKDOWN.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `to_html (function)`

```plsql
function to_html (
    p_markdown              in clob,
    p_embedded_html_mode    in t_embedded_html_mode default c_embedded_html_escape,
    p_softbreak             in varchar2             default '<br />',
    p_extra_link_attributes in wwv_flow_t_varchar2  default wwv_flow_t_varchar2() )
    return clob;
```

The following function converts a Markdown string into HTML.

**Parameters**

- `p_markdown`: The Markdown text content to be converted to HTML.
- `p_embedded_html_mode`: Specify what should happen with embedded HTML. By default it will be escaped. Set this option to `C_EMBEDDED_HTML_PRESERVE` for it to be preserved. Note that this option has security implications and should only ever…
- `p_softbreak`: Specify a raw string to be used for a softbreak, e.g. chr(10). If none is specified, `<br />` will be used.
- `p_extra_link_attributes`: A plist of additional HTML attributes for anchor elements. For example, to open all links in new tabs, set this parameter to `apex_t_varchar2('target', '_blank')`

**Returns:** <h2>APEX_MARKDOWN</h2> <ul> <li>Includes the <code>to_html</code> <strong>function</strong></li> </ul>
