# APEX_LDAP

Source: `core/ldap.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_LDAP`.

The `APEX_LDAP` package contains functions and procedures used to extract data from an LDAP server, such as OID.

Full package contracts: [APEX_LDAP](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_LDAP.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `authenticate (function)`

```plsql
function authenticate(
    p_username     in varchar2 default null,
    p_password     in varchar2 default null,
    p_search_base  in varchar2,
    p_host         in varchar2,
    p_port         in varchar2 default 389,
    p_use_ssl      in varchar2 default 'N')
    return boolean;
```

Copyright (c) 1999, 2025, Oracle and/or its affiliates. Filename: ldap.sql The `APEX_LDAP` package contains functions and procedures used to extract data from an LDAP server, such as OID. Modified: tmuth 10/22/2002 - Created This function returns a boolean…

**Parameters**

- `p_username`: Login name of the user.
- `p_password`: Password for `p_username`.
- `p_search_base`: LDAP search base, for example, dc=users,dc=my,dc=org.
- `p_host`: LDAP server host name.
- `p_port`: LDAP server port name.
- `p_use_ssl`: (Default) Set to 'N' to not use SSL. Set to 'Y' to use SSL in bind to LDAP server. Set to 'A' to use SSL with one-way authentication (requires LDAP server certificate configured in an Oracle wallet).

### `cmu_is_member (function)`

```plsql
function cmu_is_member(
    p_username     in varchar2,
    p_group        in varchar2)
return boolean;
```

**Parameters**

- `p_username`: Login name of the user.

### `get_all_user_attributes (procedure)`

```plsql
procedure get_all_user_attributes(
    p_username             in  varchar2  default null,
    p_pass                 in  varchar2  default null,
    p_auth_base            in  varchar2  default null,
    p_host                 in  varchar2,
    p_port                 in  varchar2  default 389,
    p_use_ssl              in  varchar2  default 'N',
    p_attributes           out wwv_flow_global.vc_arr2,
    p_attribute_values     out wwv_flow_global.vc_arr2,
    p_credential_static_id in  varchar2  default null );
```

This procedure returns two `OUT` arrays of `user_attribute` names and values for the user name designated by `p_username` (with password if required) using the provided auth base, host, and port.

**Parameters**

- `p_username`: Login name of the user.
- `p_pass`: Password for p_username.
- `p_auth_base`: LDAP search base, for example, `dc=users,dc=my,dc=org`.
- `p_host`: LDAP server host name.
- `p_port`: LDAP server port number.
- `p_use_ssl`: (Default) Set to 'N' to not use SSL. Set to 'Y' to use SSL in bind to LDAP server. Set to 'A' to use SSL with one-way authentication (requires LDAP server certificate configured in an Oracle wallet).
- `p_attributes`: An array of attribute names for which values are to be returned.
- `p_attribute_values`: The credential static ID (can be `NULL` for anonymous or username/pass binds). If it is not `NULL` and the credential could not be found, then raises the error `no_data_found`.
- `p_credential_static_id`: If it is not `NULL` and the credential could not be found, then raises the error `no_data_found`.

### `get_groups (function)`

```plsql
function get_groups(
    p_ldap_host            in varchar2,
    p_ldap_port            in number    default 389,
    p_use_ssl              in varchar2  default 'N',
    p_username             in varchar2,
    p_service_account      in varchar2  default null,
    p_service_account_pwd  in varchar2  default null,
    p_search_base          in varchar2  default null,
    p_scope                in binary_integer  default sys.dbms_ldap.scope_subtree,
    p_group_attribute      in varchar2  default 'cn',
    p_nested_membership    in boolean   default false,
    p_credential_static_id in varchar2  default null )
return sys.dbms_ldap_utl.string_collection;
```

**Parameters**

- `p_use_ssl`: (Default) Set to 'N' to not use SSL. Set to 'Y' to use SSL in bind to LDAP server. Set to 'A' to use SSL with one-way authentication (requires LDAP server certificate configured in an Oracle wallet).
- `p_username`: Login name of the user.
- `p_search_base`: LDAP search base, for example, dc=users,dc=my,dc=org. Default is `NULL`.
- `p_scope`: Search scope (default descends into subtrees).
- `p_nested_membership`: Set to `TRUE` if the user can hold a nested membership and `FALSE` if it has to be a direct membership of the specified group.
- `p_credential_static_id`: If it is not `NULL` and the credential could not be found, then raises the error `no_data_found`.

### `get_groups_string (function)`

```plsql
function get_groups_string(
    p_ldap_host            in varchar2,
    p_ldap_port            in number    default 389,
    p_use_ssl              in varchar2  default 'N',
    p_username             in varchar2,
    p_service_account      in varchar2  default null,
    p_service_account_pwd  in varchar2  default null,
    p_search_base          in varchar2  default null,
    p_scope                in binary_integer  default sys.dbms_ldap.scope_subtree,
    p_group_attribute      in varchar2  default 'cn',
    p_delimiter            in varchar2  default ':',
    p_nested_membership    in boolean   default false,
    p_credential_static_id in varchar2  default null )
return varchar2;
```

**Parameters**

- `p_use_ssl`: (Default) Set to 'N' to not use SSL. Set to 'Y' to use SSL in bind to LDAP server. Set to 'A' to use SSL with one-way authentication (requires LDAP server certificate configured in an Oracle wallet).
- `p_username`: Login name of the user.
- `p_search_base`: LDAP search base, for example, dc=users,dc=my,dc=org. Default is `NULL`.
- `p_scope`: Search scope (default descends into subtrees).
- `p_nested_membership`: Set to `TRUE` if the user can hold a nested membership and `FALSE` if it has to be a direct membership of the specified group.
- `p_credential_static_id`: If it is not `NULL` and the credential could not be found, then raises the error `no_data_found`.

### `get_user_attributes (procedure)`

```plsql
procedure get_user_attributes(
    p_username             in  varchar2  default null,
    p_pass                 in  varchar2  default null,
    p_auth_base            in  varchar2,
    p_host                 in  varchar2,
    p_port                 in  varchar2  default 389,
    p_use_ssl              in  varchar2  default 'N',
    p_attributes           in  wwv_flow_global.vc_arr2,
    p_attribute_values     out wwv_flow_global.vc_arr2,
    p_credential_static_id in  varchar2  default null );
```

This procedure returns an `OUT` array of `user_attribute` values for the user name designated by `p_username` (with password if required) corresponding to the attribute names passed in `p_attributes` using the provided auth base, host, and port.

**Parameters**

- `p_username`: Login name of the user.
- `p_pass`: Password for p_username.
- `p_auth_base`: LDAP search base, for example, `dc=users,dc=my,dc=org`.
- `p_host`: LDAP server host name.
- `p_port`: LDAP server port number.
- `p_use_ssl`: (Default) Set to 'N' to not use SSL. Set to 'Y' to use SSL in bind to LDAP server. Set to 'A' to use SSL with one-way authentication (requires LDAP server certificate configured in an Oracle wallet).
- `p_attributes`: An array of attribute names for which values are to be returned.
- `p_attribute_values`: The credential static ID (can be `NULL` for anonymous or username/pass binds). If it is not `NULL` and the credential could not be found, then raises the error `no_data_found`.
- `p_credential_static_id`: If it is not `NULL` and the credential could not be found, then raises the error `no_data_found`.

### `is_member (function)`

```plsql
function is_member(
    p_username             in varchar2,
    p_pass                 in varchar2  default null,
    p_auth_base            in varchar2,
    p_host                 in varchar2,
    p_port                 in varchar2  default 389,
    p_use_ssl              in varchar2  default 'N',
    p_group                in varchar2,
    p_group_base           in varchar2,
    p_nested_membership    in boolean   default false,
    p_credential_static_id in varchar2  default null )
    return boolean;
```

This function returns a boolean `TRUE` if the user named by `p_username` (with password if required) is a member of the group specified by the `p_group` and `p_group_base` parameters using the provided auth base, host, and port.

**Parameters**

- `p_username`: Login name of the user.
- `p_pass`: Password for p_username.
- `p_auth_base`: LDAP search base, for example, `dc=users,dc=my,dc=org`.
- `p_host`: LDAP server host name.
- `p_port`: LDAP server port number.
- `p_use_ssl`: (Default) Set to 'N' to not use SSL. Set to 'Y' to use SSL in bind to LDAP server. Set to 'A' to use SSL with one-way authentication (requires LDAP server certificate configured in an Oracle wallet).
- `p_group`: Name of the group to be search for membership.
- `p_group_base`: The base from which the search should be started.
- `p_nested_membership`: Set to `TRUE` if the user can hold a nested membership and `FALSE` if it has to be a direct membership of the specified group.
- `p_credential_static_id`: If it is not `NULL` and the credential could not be found, then raises the error `no_data_found`.

### `member_of (function)`

```plsql
function member_of(
    p_username             in varchar2  default null,
    p_pass                 in varchar2  default null,
    p_auth_base            in varchar2,
    p_host                 in varchar2,
    p_port                 in varchar2  default 389,
    p_use_ssl              in varchar2  default 'N',
    p_nested_membership    in boolean   default false,
    p_credential_static_id in varchar2  default null )
    return wwv_flow_global.vc_arr2;
```

This function returns an array of groups the username designated by `p_username` (with password if required) belongs to, using the provided auth base, host, and port.

**Parameters**

- `p_username`: Login name of the user.
- `p_pass`: Password for p_username.
- `p_auth_base`: LDAP search base, for example, `dc=users,dc=my,dc=org`.
- `p_host`: LDAP server host name.
- `p_port`: LDAP server port number.
- `p_use_ssl`: (Default) Set to 'N' to not use SSL. Set to 'Y' to use SSL in bind to LDAP server. Set to 'A' to use SSL with one-way authentication (requires LDAP server certificate configured in an Oracle wallet).
- `p_nested_membership`: Set to `TRUE` if the user can hold a nested membership and `FALSE` if it has to be a direct membership of the specified group.
- `p_credential_static_id`: If it is not `NULL` and the credential could not be found, then raises the error `no_data_found`.

### `member_of2 (function)`

```plsql
function member_of2(
    p_username             in varchar2  default null,
    p_pass                 in varchar2  default null,
    p_auth_base            in varchar2,
    p_host                 in varchar2,
    p_port                 in varchar2  default 389,
    p_use_ssl              in varchar2  default 'N',
    p_nested_membership    in boolean   default false,
    p_credential_static_id in varchar2  default null )
    return varchar2;
```

This function returns a `VARCHAR2` colon delimited list of groups the user name designated by `p_username` (with password if required) belongs to, using the provided auth base, host, and port.

**Parameters**

- `p_username`: Login name of the user.
- `p_pass`: Password for p_username.
- `p_auth_base`: LDAP search base, for example, `dc=users,dc=my,dc=org`.
- `p_host`: LDAP server host name.
- `p_port`: LDAP server port number.
- `p_use_ssl`: (Default) Set to 'N' to not use SSL. Set to 'Y' to use SSL in bind to LDAP server. Set to 'A' to use SSL with one-way authentication (requires LDAP server certificate configured in an Oracle wallet).
- `p_nested_membership`: Set to `TRUE` if the user can hold a nested membership and `FALSE` if it has to be a direct membership of the specified group.
- `p_credential_static_id`: If it is not `NULL` and the credential could not be found, then raises the error `no_data_found`.

### `search (function)`

```plsql
function search (
    p_username             in varchar2 default null,
    p_pass                 in varchar2 default null,
    p_auth_base            in varchar2 default null,
    p_host                 in varchar2,
    p_port                 in number   default 389,
    p_use_ssl              in varchar2 default 'N',
    p_search_base          in varchar2,
    p_search_filter        in varchar2,
    p_scope                in binary_integer default sys.dbms_ldap.scope_subtree,
    p_timeout_sec          in binary_integer default 3,
    p_attribute_names      in varchar2,
    p_credential_static_id in varchar2 default null )
    return wwv_flow_t_ldap_attributes pipelined;
```

This function searches the LDAP repository. The result is an object table of (`dn, `name`, `val`) that can, for example, be used in table() queries.

**Parameters**

- `p_username`: Username to connect as (can be `NULL` for anonymous binds).
- `p_pass`: Password of `p_username` (can be `NULL` for anonymous binds).
- `p_auth_base`: Authentication base `dn` for `p_username` (can be `NULL` for anonymous binds).
- `p_host`: LDAP server hostname.
- `p_port`: LDAP server port (default 389).
- `p_use_ssl`: 'Y' if a SSL connection is required (default 'N').
- `p_search_base`: `dn` base for the search.
- `p_search_filter`: LDAP search filter expression.
- `p_scope`: Search scope (default descends into subtrees).
- `p_timeout_sec`: Timeout for the search (default 3 seconds).
- `p_attribute_names`: Comma separated list of return attribute names.
- `p_credential_static_id`: The credential static id (can be `NULL` for anonymous or username/pass binds). If it is not `NULL` and the credential could not be found, then the error `no_data_found` is raised.
