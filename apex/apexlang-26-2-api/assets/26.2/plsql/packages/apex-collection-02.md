# APEX_COLLECTION routines, part 2

[API index](./apex-collection.md) · Source `core/collection.sql` at `origin/release-26.2` (c343ad76cd).

Full contracts: [APEX_COLLECTION](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_COLLECTION.html).

### `create_collection_from_query_b (procedure)`

```plsql
procedure create_collection_from_query_b(
    p_collection_name    in varchar2,
    p_query              in varchar2,
    p_max_row_count      in number default null,
    p_truncate_if_exists in varchar2 default 'NO' )
    ;
```

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case.
- `p_query`: The query to be executed which will populate the members of the collection. ! If `p_query` is numeric, it is assumed to be a `sys.DBMS_SQL cursor`.
- `p_max_row_count`: The maximum number of rows returned from the query in `p_query` which should be added to the collection.
- `p_truncate_if_exists`: If `YES`, then members of the collection will first be truncated if the collection exists and no error will be raised. If `NO` (or not `YES`), and the collection exists, an error will be raised.

**Example**

```plsql
declare
l_query varchar2(4000);
begin
l_query := 'select empno, ename, job, sal from emp';
apex_collection.create_collection_from_query_b (
p_collection_name => 'EMPLOYEES',
p_query           => l_query );
end;
```

### `create_collection_from_query_b (procedure)`

```plsql
procedure create_collection_from_query_b(
    p_collection_name    in varchar2,
    p_query              in varchar2,
    p_names              in wwv_flow_global.vc_arr2,
    p_values             in wwv_flow_global.vc_arr2,
    p_max_row_count      in number default null,
    p_truncate_if_exists in varchar2 default 'NO' )
    ;
```

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case.
- `p_query`: The query to be executed which will populate the members of the collection. ! If `p_query` is numeric, it is assumed to be a `sys.DBMS_SQL cursor`.
- `p_names`: Array of bind variable names used in the query statement.
- `p_values`: Array of bind variable values used in the bind variables in the query statement.
- `p_max_row_count`: The maximum number of rows returned from the query in `p_query` which should be added to the collection.
- `p_truncate_if_exists`: If `YES`, then members of the collection will first be truncated if the collection exists and no error will be raised. If `NO` (or not `YES`), and the collection exists, an error will be raised.

**Example**

```plsql
declare
l_query varchar2(4000);
begin
l_query := 'select empno, ename, job, sal from emp where deptno = :B1';
apex_collection.create_collection_from_query_b (
p_collection_name => 'EMPLOYEES',
p_query           => l_query,
p_names           => apex_string.string_to_table('B1'),
p_values          => apex_string.string_to_table('10') );
end;
```

### `create_or_truncate_collection (procedure)`

```plsql
procedure create_or_truncate_collection(
    p_collection_name in varchar2 )
    ;
```

Use this procedure to create a collection. If a collection exists with the same name for the current user in the same session for the current Application ID, all members of the collection are removed. In other words, the named collection is truncated.

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length is 255 characters. Note that collection names are case-insensitive, as the collection name will be converted to upper case.

**Example**

```plsql
begin
apex_collection.create_or_truncate_collection(
p_collection_name => 'EMPLOYEES');
end;
```

### `delete_all_app_collections (procedure)`

```plsql
procedure delete_all_app_collections(
    p_application_id in number )
    ;
```

Delete all of the collections belonging to the current user in the current APEX session for the specified application

### `delete_all_collections (procedure)`

```plsql
procedure delete_all_collections;
```

Use this procedure to delete all collections that belong to the current user in the current Oracle APEX session for the current Application ID.

**Example**

```plsql
begin
apex_collection.delete_all_collections;
end;
```

### `delete_all_collections_session (procedure)`

```plsql
procedure delete_all_collections_session;
```

Use this procedure to delete all collections that belong to the current user in the current Oracle APEX session regardless of the Application ID.

**Example**

```plsql
begin
apex_collection.delete_all_collections_session;
end;
```

### `delete_collection (procedure)`

```plsql
procedure delete_collection(
    p_collection_name in varchar2 )
    ;
```

Use this procedure to delete a named collection. All members that belong to the collection are removed and the named collection is dropped. If the named collection does not exist for the same user in the current session for the current Application ID, an…

**Parameters**

- `p_collection_name`: The name of the collection.The maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case.

**Example**

```plsql
begin
apex_collection.delete_collection(
p_collection_name => 'EMPLOYEE');
end;
```

### `delete_member (procedure)`

```plsql
procedure delete_member(
    p_collection_name in varchar2,
    p_seq             in number )
    ;
```

Use this procedure to delete a specified member from a given named collection. If the named collection does not exist for the same user in the current session for the current Application ID, an application error is raised. If the member specified by sequence…

**Parameters**

- `p_collection_name`: The name of the collection to delete the specified member from. The maximum length is 255 characters. Collection names are not case sensitive and are converted to upper case.
- `p_seq`: This is the sequence ID of the collection member to be deleted.

**Example**

```plsql
begin
apex_collection.delete_member(
p_collection_name => 'EMPLOYEES',
p_seq             => '2');
end;
```

### `delete_members (procedure)`

```plsql
procedure delete_members(
    p_collection_name in varchar2,
    p_attr_number     in number,
    p_attr_value      in varchar2)
    ;
```

Use this procedure to delete all members from a given named collection where the attribute specified by the attribute number equals the supplied value. If the named collection does not exist for the same user in the current session for the current…

**Parameters**

- `p_collection_name`: The name of the collection to delete the specified members from. Collection names are not case sensitive and are converted to upper case.
- `p_attr_number`: The attribute number of the member attribute used to match for the specified attribute value for deletion. Valid values are 1 through 50 and null.
- `p_attr_value`: The attribute value of the member attribute used to match for deletion. Maximum length can be 4,000 bytes. The attribute value is truncated to 4,000 bytes, if greater than this amount.

**Example**

```plsql
begin
apex_collection.delete_members(
p_collection_name => 'GROCERIES'
p_attr_number     => 5,
p_attr_value      => 'APPLE' );
commit;
end;
```

### `get_member_md5 (function)`

```plsql
function get_member_md5(
    p_collection_name in varchar2,
    p_seq             in number )
    return varchar2
    ;
```

Use this function to compute and return the message digest of the attributes for the member specified by the sequence ID. This computation of message digest is equal to the computation performed natively by collections. Thus, the result of this function… Note: The function name includes 'MD5' for historical reasons.…

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length can be 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case.
- `p_seq`: Sequence ID of the collection member.

**Example**

```plsql
declare
l_md5 varchar2(4000);
begin
l_md5 := apex_collection.get_member_md5(
p_collection_name => 'GROCERIES'
p_seq             => 10 );
end;
```

### `merge_members (procedure)`

```plsql
procedure merge_members (
    p_collection_name in varchar2,
    p_seq             in wwv_flow_global.vc_arr2 default empty_vc_arr,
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
    p_null_index      in number   default 1,
    p_null_value      in varchar2 default null,
    p_init_query      in varchar2 default null)
    ;
```

Use this procedure to merge members of the given named collection with the values passed in the arrays. If the named collection does not exist, it will be created. If `p_init_query` is provided, the collection is created from the supplied SQL query. If the… Note: Any character attribute exceeding 4,000 characters is…

**Parameters**

- `p_collection_name`: The name of the collection. Maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case. p_c001 ... pc050: Array of character attribute values to…
- `p_seq`: Identifies the sequence number of the collection member to be merged.
- `p_null_index`: That is if the element identified by this value is `NULL`, then treat this row as a `NULL` row. For example, if `p_null_index` is 3, then `p_c003` is treated as a `NULL` row In other words, tell the merge function to…
- `p_null_value`: Used with the `p_null_index` argument. Identifies the `NULL` value. If used, this value must not be `NULL`. A typical value for this argument is "0".
- `p_init_query`: If the collection does not exist, the collection is created using this query.

### `move_member_down (procedure)`

```plsql
procedure move_member_down(
    p_collection_name in varchar2,
    p_seq             in number )
    ;
```

Use this procedure to move the sequence ID of a specified member in the given named collection down by one (subtract one), swapping the sequence ID with the one it is replacing. For example, 3 becomes 2 and 2 becomes 3. If a collection does not exist with…

**Parameters**

- `p_collection_name`: The name of the collection. Collection names are not case sensitive and are converted to upper case.
- `p_seq`: This is the sequence ID of the collection member to be moved down by one.

### `move_member_up (procedure)`

```plsql
procedure move_member_up(
    p_collection_name in varchar2,
    p_seq             in number )
    ;
```

Use this procedure to move the sequence ID of a specified member in the given named collection up by one (add one), swapping the sequence ID with the one it is replacing. For example, 2 becomes 3 and 3 becomes 2. If a collection does not exist with the…

**Parameters**

- `p_collection_name`: The name of the collection. Collection names are not case sensitive and are converted to upper case.
- `p_seq`: This is the sequence ID of the collection member to be moved up by one.

### `resequence_collection (procedure)`

```plsql
procedure resequence_collection(
    p_collection_name in varchar2 )
    ;
```

For a named collection, use this procedure to update the `seq_id` value of each member so that no gaps exist in the sequencing. For example, a collection with the following set of sequence IDs (1,2,3,5,8,9) becomes (1,2,3,4,5,6). If a collection does not…

**Parameters**

- `p_collection_name`: The name of collection.The maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case.

**Example**

```plsql
begin
apex_collection.resequence_collection (
p_collection_name => 'DEPARTMENTS');
end;
```

### `reset_collection_changed (procedure)`

```plsql
procedure reset_collection_changed(
    p_collection_name in varchar2 )
    ;
```

Use this procedure to reset the 'collection changed' flag (mark as not changed) for a given collection. If a collection does not exist with the specified name for the current user in the same session and for the current Application ID, an application error…

**Parameters**

- `p_collection_name`: The name of the collection.

**Example**

```plsql
begin
apex_collection.reset_collection_changed (
p_collection_name => 'DEPARTMENTS');
end;
```

### `reset_collection_changed_all (procedure)`

```plsql
procedure reset_collection_changed_all;
```

Use this procedure to reset the 'collection changed' flag (mark as not changed) for all collections in the user's current session.

**Example**

```plsql
begin
apex_collection.reset_collection_changed_all;
end;
```

### `sort_members (procedure)`

```plsql
procedure sort_members(
    p_collection_name       in varchar2,
    p_sort_on_column_number in number )
    ;
```

Use this procedure to reorder the members of a given collection by the column number specified by `p_sort_on_column_number`. This sorts the collection by a particular column/attribute in the collection and reassigns the sequence IDs of each number such that…

**Parameters**

- `p_collection_name`: The name of the collection. Collection names are not case sensitive and are converted to upper case.
- `p_sort_on_column_number`: The column number used to sort the collection. The domain of possible values is 1 to 50.

**Example**

```plsql
begin
apex_collection.sort_members (
p_collection_name       => 'DEPARTMENTS',
p_sort_on_column_number => '2';
end;
```

### `truncate_collection (procedure)`

```plsql
procedure truncate_collection(
    p_collection_name in varchar2 )
    ;
```

Use this procedure to remove all members from a named collection. If a collection does not exist with the specified name for the current user in the same session and for the current Application ID, an application error is raised.

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case.

**Example**

```plsql
begin
apex_collection.truncate_collection(
p_collection_name => 'DEPARTMENTS');
end;
```

### `update_member (procedure)`

```plsql
procedure update_member(
    p_collection_name in varchar2,
    p_seq           in number,
    p_c001          in varchar2 default null,
    p_c002          in varchar2 default null,
    p_c003          in varchar2 default null,
    p_c004          in varchar2 default null,
    p_c005          in varchar2 default null,
    p_c006          in varchar2 default null,
    p_c007          in varchar2 default null,
    p_c008          in varchar2 default null,
    p_c009          in varchar2 default null,
    p_c010          in varchar2 default null,
    p_c011          in varchar2 default null,
    p_c012          in varchar2 default null,
    p_c013          in varchar2 default null,
    p_c014          in varchar2 default null,
    p_c015          in varchar2 default null,
    p_c016          in varchar2 default null,
    p_c017          in varchar2 default null,
    p_c018          in varchar2 default null,
    p_c019          in varchar2 default null,
    p_c020          in varchar2 default null,
    p_c021          in varchar2 default null,
    p_c022          in varchar2 default null,
    p_c023          in varchar2 default null,
    p_c024          in varchar2 default null,
    p_c025          in varchar2 default null,
    p_c026          in varchar2 default null,
    p_c027          in varchar2 default null,
    p_c028          in varchar2 default null,
    p_c029          in varchar2 default null,
    p_c030          in varchar2 default null,
    p_c031          in varchar2 default null,
    p_c032          in varchar2 default null,
    p_c033          in varchar2 default null,
    p_c034          in varchar2 default null,
    p_c035          in varchar2 default null,
    p_c036          in varchar2 default null,
    p_c037          in varchar2 default null,
    p_c038          in varchar2 default null,
    p_c039          in varchar2 default null,
    p_c040          in varchar2 default null,
    p_c041          in varchar2 default null,
    p_c042          in varchar2 default null,
    p_c043          in varchar2 default null,
    p_c044          in varchar2 default null,
    p_c045          in varchar2 default null,
    p_c046          in varchar2 default null,
    p_c047          in varchar2 default null,
    p_c048          in varchar2 default null,
    p_c049          in varchar2 default null,
    p_c050          in varchar2 default null,
    p_n001          in number   default null,
    p_n002          in number   default null,
    p_n003          in number   default null,
    p_n004          in number   default null,
    p_n005          in number   default null,
    p_d001          in date     default null,
    p_d002          in date     default null,
    p_d003          in date     default null,
    p_d004          in date     default null,
    p_d005          in date     default null,
    p_clob001       in clob     default empty_clob(),
    p_blob001       in blob     default empty_blob(),
    p_xmltype001    in sys.xmltype  default null )
    ;
```

Use this procedure to update the specified member in the given named collection. If a collection does not exist with the specified name for the current user in the same session and for the current Application ID, an application error is raised. If the member… Note: Using this procedure sets the columns identified and…

**Parameters**

- `p_collection_name`: The name of the collection to update.
- `p_seq`: The sequence ID of the member to update. p_c001 ... pc050: Attribute value of the member to be updated. p_n001 ... p_n005: Attribute value of the numeric attributes to be updated. p_d001 ... p_d005: Attribute value of…
- `p_clob001`: Use p_clob001 for collection member attributes that exceed 4,000 characters.
- `p_blob001`: Use p_blob001 for binary collection member attributes.
- `p_xmltype001`: Use p_xmltype001 to store well-formed XML.
