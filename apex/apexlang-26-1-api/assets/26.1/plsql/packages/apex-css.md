# APEX_CSS

Source: `core/wwv_flow_css_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_CSS_API`.

The APEX_CSS package provides utility functions for adding CSS styles to HTTP output. This package is usually used for plug-in development.

Full package contracts: [APEX_CSS](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_CSS.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add (procedure)`

```plsql
procedure add (
    p_css in varchar2,
    p_key in varchar2 default null );
```

This procedure adds a CSS style snippet that is included inline in the HTML output. Use this procedure to add new CSS style declarations.

**Parameters**

- `p_css`: The CSS style snippet. For example, `#test {color:#fff}`
- `p_key`: Identifier for the style snippet. If specified and a style snippet with the same name has already been added the new style snippet will be ignored.

### `add_3rd_party_library_file (procedure), deprecated`

```plsql
procedure add_3rd_party_library_file (
    p_library     in varchar2,
    p_file_name   in varchar2 default null,
    p_directory   in varchar2 default null,
    p_version     in varchar2 default null,
    p_media_query in varchar2 default null,
    p_attributes  in varchar2 default null );
```

This procedure adds the link tag to load a 3rd party CSS file and also takes into account the specified Content Delivery Network (CDN) for the application. Supported libraries include: - jQuery - jQueryUI If a library has already been added, it is not added… Note: Callers are responsible for escaping this parameter.

**Parameters**

- `p_library`: Use one of the `c_library_*` constants
- `p_file_name`: Specifies the file name without version, `.min` and `.css` If no file name is provided, the default library file will be loaded.
- `p_directory`: (Optional) Directory where the file P_FILE_NAME is located.
- `p_version`: (Optional) If no value is provided, then uses the same version shipped with APEX.
- `p_media_query`: (Optional) Value that is set as media query.
- `p_attributes`: Extra attributes to add to the link tag.

### `add_file (procedure)`

```plsql
procedure add_file (
    p_name           in varchar2,
    p_directory      in varchar2 default wwv_flow.g_image_prefix || 'css/',
    p_version        in varchar2 default null,
    p_skip_extension in boolean  default false,
    p_media_query    in varchar2 default null,
    p_ie_condition   in varchar2 default null,
    p_attributes     in varchar2 default null,
    p_key            in varchar2 default null );
```

This procedure adds the link tag to load a CSS library. If a library has already been added, it will not be added a second time. Note: Callers are responsible for escaping this parameter.

**Parameters**

- `p_name`: Name of the CSS file.
- `p_directory`: Beginning of the URL where the CSS file should be read from. If you use this function for a plug-in you should set this parameter to `p_plugin.file_prefix`.
- `p_version`: Identifier of the version of the CSS file. The version will be added to the CSS filename. In most cases you should use the default of NULL as the value.
- `p_skip_extension`: The function automatically adds `.css` to the CSS filename. If set to `TRUE`, the function ignores this addition.
- `p_media_query`: Value set as media query.
- `p_ie_condition`: (Desupported) Condition used as Internet Explorer condition.
- `p_attributes`: Extra attributes to add to the link tag.
