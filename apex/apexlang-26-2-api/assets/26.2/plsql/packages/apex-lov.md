# APEX_LOV

Source: `core/wwv_flow_lov_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_LOV_API`.

Public API for LOV related functions

Full package contracts: [APEX_LOV](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_LOV.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `evaluate_filter (function)`

```plsql
function evaluate_filter(
    p_lov_data                in wwv_flow_t_temp_lov_data,
    p_filter_type             in wwv_flow_exec_api.t_filter_type,
    p_filter_values           in varchar2                               default null,
    p_null_result             in varchar2                               default 'N',
    p_case_sensitive          in varchar2                               default 'N',
    p_column_case             in varchar2                               default 'M',
    p_filter_search_operator  in wwv_flow_exec_api.t_search_operator    default null )
    return varchar2;
```

evaluates a filter on the LOV data and returns 'Y' or 'N'. To be used in a region SQL Query for columns with multiple values enabled (e.g. Interactive Grid "Checkbox" or "Shuttle" columns). PARAMETERS p_lov_data LOV data to evaluate the filter on…

### `get_multi_value_lov_data (function)`

```plsql
function get_multi_value_lov_data (
    p_values           in varchar2,
    p_separator        in varchar2                             default ':',
    p_populate_display in varchar2                             default 'N',
    p_multi_value_type in wwv_flow_exec_api.t_multi_value_type default wwv_flow_exec_api.c_multi_value_separated )
    return wwv_flow_t_temp_lov_data;
```

Copyright (c) Oracle Corporation 2009 - 2024. All Rights Reserved. NAME wwv_flow_lov_api.sql DESCRIPTION Public API for LOV related functions MODIFIED (MM/DD/YYYY) cczarski 04/04/2019 - Created Public type definitions Public constant definitions Global…

### `get_remote_lov_data (function)`

```plsql
function get_remote_lov_data(
    p_lov_id       in number,
    p_return_value in varchar2 default null ) return wwv_flow_t_temp_lov_data pipelined;
```

fetches Display and Return values for a shared LOV based on a remote data source. PARAMETERS p_lov_id Shared LOV ID to fetch data from p_return_value If given, only data for this return value is fetched. RETURNS Display and return values as the…
