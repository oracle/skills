# APEX_EXTENSION

Source: `core/wwv_extension_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_EXTENSION_API`.

The `APEX_EXTENSION` package contains utility functions used for invoking extension applications.

Full package contracts: [APEX_EXTENSION](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_EXTENSION.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_menu_entry (procedure)`

```plsql
procedure add_menu_entry(
    p_label            in varchar2,
    p_url              in varchar2,
    p_display_sequence in number    default null,
    p_description      in varchar2  default null,
    p_is_public        in boolean   default false,
    p_tab_identifier   in varchar2  default null,
    p_workspace        in varchar2  default null );
```

This procedure adds a builder extension menu link. It requires the `APEX_ADMINISTRATOR_ROLE`.

**Parameters**

- `p_label`: Menu entry label. Must be unique within a workspace.
- `p_url`: The menu entry's url.
- `p_display_sequence`: (Optional) Display sequence for sorting menu entry. Default is `NULL`: the value will be calculated and the entry is appended as last.
- `p_description`: (Optional) Description.
- `p_is_public`: Default `FALSE`. If `TRUE`, the entry is available for subscribing workspaces. The value `TRUE` can only be set for extension workspaces. If the given workspace is not enabled for hosting extensions the flag will be…
- `p_workspace`: Default is null, which means the menu entry is created for the current workspace. Value can be set to any existing workspace name.

### `get_builder_link (function)`

```plsql
function get_builder_link (
    p_app_id          in number,
    p_page_id         in number   default null,
    p_view_name       in varchar2 default null,
    p_component_id    in number   default null,
    p_as_data_action  in varchar2 default 'N' )
    return varchar2;
```

Generate an action fragment or action data atributtes to open the APEX Builder window or tab, redirect and focus on a specific component

### `get_grantor_workspace (function)`

```plsql
function get_grantor_workspace return varchar2;
```

This function gets current grantor workspace name.

**Returns:** Workspace name of grantor workspace

### `remove_menu_entry (procedure)`

```plsql
procedure remove_menu_entry(
    p_label       in varchar2,
    p_workspace   in varchar2  default null );
```

This procedure removes an existing builder extension menu link entry. This procedure requires the `APEX_ADMINISTRATOR_ROLE`.

**Parameters**

- `p_label`: Menu entry label.
- `p_workspace`: Default is `NULL`, which means the menu entry is from the current workspace. Value can be set to any existing workspace name.

### `set_workspace (procedure)`

```plsql
procedure set_workspace(
    p_id in number);
```

Copyright (c) 2024, 2025, Oracle and/or its affiliates. Filename: wwv_extension_api.sql Alias: `APEX_EXTENSION` The `APEX_EXTENSION` package contains utility functions used for invoking extension applications. This API can be used in the following contexts:…

**Parameters**

- `p_id`: The ID of the workspace to be accessed.

### `set_workspace (procedure)`

```plsql
procedure set_workspace(
    p_name in varchar2);
```

**Parameters**

- `p_name`: The (display) name of the workspace to be accessed.
