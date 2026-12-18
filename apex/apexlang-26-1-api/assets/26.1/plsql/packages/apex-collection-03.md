# APEX_COLLECTION routines, part 3

[API index](./apex-collection.md) · Source `core/collection.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_COLLECTION](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_COLLECTION.html).

### `update_members (procedure)`

```plsql
procedure update_members (
    p_collection_name in varchar2,
    p_seq             in wwv_flow_global.vc_arr2,
    p_c001            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c002            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c003            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c004            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c005            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c006            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c007            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c008            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c009            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c010            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c011            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c012            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c013            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c014            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c015            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c016            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c017            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c018            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c019            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c020            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c021            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c022            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c023            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c024            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c025            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c026            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c027            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c028            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c029            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c030            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c031            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c032            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c033            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c034            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c035            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c036            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c037            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c038            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c039            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c040            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c041            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c042            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c043            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c044            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c045            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c046            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c047            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c048            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c049            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_c050            in wwv_flow_global.vc_arr2 default empty_vc_arr,
    p_n001            in wwv_flow_global.n_arr   default empty_n_arr,
    p_n002            in wwv_flow_global.n_arr   default empty_n_arr,
    p_n003            in wwv_flow_global.n_arr   default empty_n_arr,
    p_n004            in wwv_flow_global.n_arr   default empty_n_arr,
    p_n005            in wwv_flow_global.n_arr   default empty_n_arr,
    p_d001            in wwv_flow_global.d_arr   default empty_d_arr,
    p_d002            in wwv_flow_global.d_arr   default empty_d_arr,
    p_d003            in wwv_flow_global.d_arr   default empty_d_arr,
    p_d004            in wwv_flow_global.d_arr   default empty_d_arr,
    p_d005            in wwv_flow_global.d_arr   default empty_d_arr )
    ;
```

Use this procedure to update the array of members for the given named collection. If a collection does not exist with the specified name for the current user in the same session and for the current Application ID, an application error is raised. The count of… Note: Any character attribute exceeding 4,000 characters…

**Parameters**

- `p_collection_name`: The name of the collection to update. Maximum length is 255 bytes. Collection names are not case sensitive and are converted to upper case.
- `p_seq`: Array of member sequence IDs to be updated. The count of the `p_seq` array is used across all arrays. p_c001 through p_c050: Array of attribute values to be updated. p_n001 through p_n005: Array of numeric attribute…

### `update_member_attribute (procedure)`

```plsql
procedure update_member_attribute(
    p_collection_name in varchar2,
    p_seq             in number,
    p_attr_number     in number,
    p_attr_value      in varchar2)
    ;
```

**Parameters**

- `p_collection_name`: The name of the collection to update.
- `p_seq`: The sequence ID of the member to update.
- `p_attr_number`: Attribute number of the member attribute to be updated. Valid values are 1 through 50. Any number outside of this range is ignored.
- `p_attr_value`: Attribute value of the member attribute to be updated.

### `update_member_attribute (procedure)`

```plsql
procedure update_member_attribute(
    p_collection_name in varchar2,
    p_seq             in number,
    p_clob_number     in number,
    p_clob_value      in clob)
    ;
```

**Parameters**

- `p_collection_name`: The name of the collection to update.
- `p_seq`: The sequence ID of the member to update.
- `p_clob_number`: Attribute number of the CLOB member attribute to be updated. Valid value is 1. Any number outside of this range will be ignored.
- `p_clob_value`: Attribute value of the CLOB member attribute to be updated.

**Example**

```plsql
begin
apex_collection.update_member_attribute (
p_collection_name => 'Departments',
p_seq             => 2,
p_clob_number     => 1,
p_clob_value      => 'Engineering');
end;
```

### `update_member_attribute (procedure)`

```plsql
procedure update_member_attribute(
    p_collection_name in varchar2,
    p_seq             in number,
    p_blob_number     in number,
    p_blob_value      in blob)
    ;
```

**Parameters**

- `p_collection_name`: The name of the collection to update.
- `p_seq`: The sequence ID of the member to update.
- `p_blob_number`: Attribute number of the BLOB member attribute to be updated. Valid value is 1. Any number outside of this range will be ignored.
- `p_blob_value`: Attribute value of the BLOB member attribute to be updated.

**Example**

```plsql
begin
apex_collection.update_member_attribute (
p_collection_name => 'Departments',
p_seq             => 2,
p_blob_number     => 1,
p_blob_value      => l_blob_content);
end;
```

### `update_member_attribute (procedure)`

```plsql
procedure update_member_attribute(
    p_collection_name in varchar2,
    p_seq             in number,
    p_xmltype_number  in number,
    p_xmltype_value   in sys.xmltype)
    ;
```

**Parameters**

- `p_collection_name`: The name of the collection to update.
- `p_seq`: The sequence ID of the member to update.
- `p_xmltype_number`: Attribute number of the XMLTYPE member attribute to be updated. Valid value is 1. Any number outside of this range will be ignored.
- `p_xmltype_value`: Attribute value of the XMLTYPE member attribute to be updated.

**Example**

```plsql
begin
apex_collection.update_member_attribute (
p_collection_name    => 'Departments',
p_seq                => 2,
p_xmltype_number     => 1,
p_xmltype_value      => l_xmltype_content);
end;
```

### `update_member_attribute (procedure)`

```plsql
procedure update_member_attribute(
    p_collection_name in varchar2,
    p_seq             in number,
    p_attr_number     in number,
    p_number_value    in number)
    ;
```

**Parameters**

- `p_collection_name`: The name of the collection to update.
- `p_seq`: The sequence ID of the member to update.
- `p_attr_number`: Attribute number of the NUMBER member attribute to be updated. Valid values are 1 though 5. Any number outside of this range will be ignored.
- `p_number_value`: Attribute value of the NUMBER member attribute to be updated.

**Example**

```plsql
begin
apex_collection.update_member_attribute (
p_collection_name    => 'Departments',
p_seq                => 2,
p_attr_number        => 1,
p_number_value       => 3000);
end;
```

### `update_member_attribute (procedure)`

```plsql
procedure update_member_attribute(
    p_collection_name in varchar2,
    p_seq             in number,
    p_attr_number     in number,
    p_date_value      in date)
    ;
```

**Parameters**

- `p_collection_name`: The name of the collection to update.
- `p_seq`: The sequence ID of the member to update.
- `p_attr_number`: Attribute number of the DATE member attribute to be updated. Valid values are 1 though 5. Any number outside of this range will be ignored.
- `p_date_value`: Attribute value of the DATE member attribute to be updated.

**Example**

```plsql
begin
apex_collection.update_member_attribute (
p_collection_name    => 'Departments',
p_seq                => 2,
p_attr_number        => 1,
p_number_value       => sysdate);
end;
```
