# APEX_SEARCH

Source: `core/wwv_flow_search_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_SEARCH_API`.

The `APEX_SEARCH` package provides search functionality for your applications.

Full package contracts: [APEX_SEARCH](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_SEARCH.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `query_expert_search (function)`

```plsql
function query_expert_search(
    p_search_expression in varchar2 )
    return clob;
```

This function converts an end-user search query into the corresponding Oracle Text syntax, allowing for advanced and precise searching capabilities. It processes the search expression and generates a custom search query that can be used with Oracle Text for…

**Parameters**

- `p_search_expression`: End-user search query to convert to Oracle Text syntax. It can include various search operators and keywords.

**Returns:** The generated Oracle Text query based on the provided search expression.

### `query_search_engine (function)`

```plsql
function query_search_engine (
    p_search_expression in varchar2)
    return clob;
```

This function converts a simple end-user search query into the corresponding Oracle Text syntax for a smart search that incorporates query relaxation. It executes the most restrictive version of a query first (such as exact match search), then progressively…

**Parameters**

- `p_search_expression`: End-user search query to convert to Oracle Text syntax.

**Returns:** The generated Oracle Text query based on the provided search expression.

### `search (function)`

```plsql
function search(
    p_search_static_ids      in wwv_flow_t_varchar2,
    p_search_expression      in varchar2,
    p_apply_order_bys        in varchar2           default 'Y',
    p_return_total_row_count in varchar2           default 'N' )
    return wwv_flow_t_search_result_table pipelined;
```

Copyright (c) 2022, 2024, Oracle and/or its affiliates. Filename: wwv_flow_search_api.sql The `APEX_SEARCH` package provides search functionality for your applications. Modified: cczarski 06/10/2022 - Created Constants Global types Globals This function…

**Parameters**

- `p_search_static_ids`: List of Search Configuration Static IDs to search within.
- `p_search_expression`: Terms to use in search.
- `p_apply_order_bys`: Whether to apply the sort settings defined in the search configuration. Pass `N` in when the query applies its own `ORDER BY` clause.
- `p_return_total_row_count`: Whether to return the total row count.

**Returns:** A table of search results, as defined by the `APEX_SEARCH_RESULT_TABLE` object type. The following columns are available. `CONFIG_LABEL`: Label of the search configuration this result comes from. `CONFIG_ID`: Internal ID of the search…
