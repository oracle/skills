# APEX_COLLECTION routines, part 1

[API index](./apex-collection.md) · Source `core/collection.sql` at `origin/release-26.1` (c7510cf46e).

Full contracts: [APEX_COLLECTION](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_COLLECTION.html).

### `add_member (procedure)`

```plsql
procedure add_member(
    p_collection_name in varchar2,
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
    p_xmltype001    in sys.xmltype  default null,
    p_generate_md5  in varchar2 default 'NO' )
    ;
```

Use this procedure to add a new member to an existing collection. An error is raised if the specified collection does not exist for the current user in the same session for the current Application ID. Gaps are not used when adding a new member, so an… Note: Any attribute value exceeding 4,000 bytes will be truncated…

**Parameters**

- `p_collection_name`: The name of an existing collection. Maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case. p_c001 ... pc050: Attribute value of the member…
- `p_clob001`: Use p_clob001 for collection member attributes that exceed 4,000 characters.
- `p_blob001`: Use p_blob001 for binary collection member attributes.
- `p_xmltype001`: Use p_xmltype001 to store well-formed XML.
- `p_generate_md5`: Valid values include `YES` and `NO`. `YES` to specify if the message digest of the data of the collection member should be computed. Use this parameter to compare the MD5 of the collection member with another member or…

**Example**

```plsql
begin
apex_collection.add_member(
p_collection_name => 'GROCERIES',
p_c001            => 'Grapes',
p_c002            => 'Imported',
p_n001            => 125,
p_d001            => sysdate );
end;
```

### `add_member (function)`

```plsql
function add_member(
    p_collection_name in varchar2,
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
    p_xmltype001    in sys.xmltype  default null,
    p_generate_md5  in varchar2 default 'NO' )
    return number
    ;
```

Use this function to add a new member to an existing collection. Calling this function returns the sequence ID of the newly added member. An error is raised if the specified collection does not exist for the current user in the same session for the current… Note: Any attribute value exceeding 4,000 bytes will be…

**Parameters**

- `p_collection_name`: The name of an existing collection. Maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case. p_c001 ... pc050: Attribute value of the member…
- `p_clob001`: Use p_clob001 for collection member attributes that exceed 4,000 characters.
- `p_blob001`: Use p_blob001 for binary collection member attributes.
- `p_xmltype001`: Use p_xmltype001 to store well-formed XML.
- `p_generate_md5`: Valid values include `YES` and `NO`. `YES` to specify if the message digest of the data of the collection member should be computed. Use this parameter to compare the MD5 of the collection member with another member or…

**Example**

```plsql
declare:
l_seq number;
begin
l_seq := apex_collection.add_member(
p_collection_name => 'GROCERIES'
p_c001            => 'Grapes',
p_c002            => 'Imported',
p_n001            => 125,
p_d001            => sysdate );
end;
```

### `add_members (procedure)`

```plsql
procedure add_members (
    p_collection_name in varchar2,
    p_c001            in wwv_flow_global.vc_arr2,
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
    p_d005            in wwv_flow_global.d_arr   default empty_d_arr,
    p_generate_md5    in varchar2 default 'NO')
    ;
```

Use this procedure to add an array of members to a collection. An error is raised if the specified collection does not exist for the current user in the same session for the current Application ID. Gaps are not used when adding a new member, so an existing… Note: Any character attribute exceeding 4,000 characters is…

**Parameters**

- `p_collection_name`: The name of an existing collection. Maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case. p_c001 ... pc050: Array of character attribute…
- `p_generate_md5`: Valid values include `YES` and `NO`. `YES` to specify if the message digest of the data of the collection member should be computed. Use this parameter to compare the MD5 of the collection member with another member or…

**Example**

```plsql
begin
apex_collection.add_members(
p_collection_name => 'EMPLOYEE',
p_c001            => l_arr1,
p_c002            => l_arr2);
end;
```

### `collection_exists (function)`

```plsql
function collection_exists(
    p_collection_name in varchar2 )
    return boolean
    ;
```

Use this function to determine if a collection exists. A `TRUE` is returned if the specified collection exists for the current user in the current session for the current Application ID, otherwise `FALSE` is returned.

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case.

**Example**

```plsql
begin
l_exists := apex_collection.collection_exists (
p_collection_name => 'EMPLOYEES');
end;
```

### `collection_has_changed (function)`

```plsql
function collection_has_changed(
    p_collection_name in varchar2 )
    return boolean
    ;
```

Use this function to determine if a collection has changed since it was created, or if the 'collection changed' flag was reset.

**Parameters**

- `p_collection_name`: The name of the collection. An error is returned if this collection does not exist with the specified name of the current user and in the same session.

**Example**

```plsql
declare
l_exists boolean;
begin
l_exists := apex_collection.collection_has_changed (
p_collection_name => 'EMPLOYEES');
end;
```

### `collection_member_count (function)`

```plsql
function collection_member_count(
    p_collection_name in varchar2 )
    return number
    ;
```

Use this function to get the total number of members for the named collection. If gaps exist, the total member count returned is not equal to the highest sequence ID in the collection. Note: If the named collection does not exists for the current user in the current session and for the current App ID, an application…

**Parameters**

- `p_collection_name`: The name of the collection.The maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case.

**Example**

```plsql
begin
l_count := apex_collection.collection_member_count( p_collection_name => 'DEPARTMENTS');
end;
```

### `create_collection (procedure)`

```plsql
procedure create_collection(
    p_collection_name    in varchar2,
    p_truncate_if_exists in varchar2 default 'NO' )
    ;
```

Use this procedure to create an empty collection that does not already exist. If a collection exists with the same name for the current user in the same session for the current Application ID, an application error is raised.

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length is 255 characters. Note that collection names are case-insensitive, as the collection name will be converted to upper case.
- `p_truncate_if_exists`: If `YES`, then members of the collection will first be truncated if the collection exists and no error will be raised. If `NO` (or not `YES`), and the collection exists, an error will be raised.

**Example**

```plsql
begin
apex_collection.create_collection(
p_collection_name => 'EMPLOYEES');
end;
```

### `create_collection_from_query (procedure)`

```plsql
procedure create_collection_from_query(
    p_collection_name    in varchar2,
    p_query              in varchar2,
    p_generate_md5       in varchar2 default 'NO',
    p_truncate_if_exists in varchar2 default 'NO' )
    ;
```

Use this procedure to create a collection from a supplied query. The query is parsed as the application owner. This method can be used with a query with up to 50 columns in the `SELECT` clause. These columns in the SELECT clause populates the 50 character…

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length is 255 characters. Note that collection names are case-insensitive, as the collection name will be converted to upper case.
- `p_query`: Query to execute to populate the members of the collection. ! If p_query is numeric, it is assumed to be a `sys.DBMS_SQL` cursor.
- `p_generate_md5`: Valid values include `YES` and `NO`. `YES` to specify if the message digest of the data of the collection member should be computed. Use this parameter to compare the MD5 of the collection member with another member or…
- `p_truncate_if_exists`: If `YES`, then members of the collection will first be truncated if the collection exists and no error will be raised. If `NO` (or not `YES`), and the collection exists, an error will be raised.

**Example**

```plsql
begin
l_query := 'select make, model, year from AUTOs';
apex_collection.create_collection_from_query (
p_collection_name => 'AUTO',
p_query           => l_query,
p_generate_md5    => 'yes');
end;
```

### `create_collection_from_query2 (procedure)`

```plsql
procedure create_collection_from_query2(
    p_collection_name    in varchar2,
    p_query              in varchar2,
    p_generate_md5       in varchar2 default 'NO',
    p_truncate_if_exists in varchar2 default 'NO' )
    ;
```

Use this procedure to create a collection from a supplied query. This method is identical to `CREATE_COLLECTION_FROM_QUERY`, however, the first 5 columns of the `SELECT` clause must be numeric and the next 5 must be date. After the numeric and date columns,…

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length is 255 characters. Note that collection names are case-insensitive, as the collection name will be converted to upper case.
- `p_query`: Query to execute to populate the members of the collection. ! If p_query is numeric, it is assumed to be a `sys.DBMS_SQL` cursor.
- `p_generate_md5`: Valid values include `YES` and `NO`. `YES` to specify if the message digest of the data of the collection member should be computed. Use this parameter to compare the MD5 of the collection member with another member or…
- `p_truncate_if_exists`: If `YES`, then members of the collection will first be truncated if the collection exists and no error will be raised. If `NO` (or not `YES`), and the collection exists, an error will be raised.

**Example**

```plsql
begin
apex_collection.create_collection_from_query2 (
p_collection_name => 'EMPLOYEE',
p_query => 'select empno, sal, comm, deptno, null, hiredate, null, null, null, null, ename, job, mgr from emp',
p_generate_md5 => 'no');
end;
```

### `create_collection_from_queryb2 (procedure)`

```plsql
procedure create_collection_from_queryb2(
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
l_query := 'select empno, sal, comm, deptno, null, hiredate, null, null, null, null, ename, job, mgr
from emp where deptno = 10';
apex_collection.create_collection_from_queryb2 (
p_collection_name => 'EMPLOYEES',
p_query           => l_query );
end;
```

### `create_collection_from_queryb2 (procedure)`

```plsql
procedure create_collection_from_queryb2(
    p_collection_name    in varchar2,
    p_query              in varchar2,
    p_names              in wwv_flow_global.vc_arr2,
    p_values             in wwv_flow_global.vc_arr2,
    p_max_row_count      in number default null,
    p_truncate_if_exists in varchar2 default 'NO' );
```

**Parameters**

- `p_collection_name`: The name of the collection. The maximum length is 255 bytes. Note that collection names are case-insensitive, as the collection name will be converted to upper case.
- `p_query`: The query to be executed which will populate the members of the collection. ! If `p_query` is numeric, it is assumed to be a `sys.DBMS_SQL cursor`.
- `p_names`: Array of bind variable names used in the query statement.
- `p_values`: Array of bind variable values used in the bind variables in the query statement.
- `p_max_row_count`: The maximum number of rows returned from the query in `p_query` which should be added to the collection.
- `p_truncate_if_exists`: If `YES`, then members of the collection will first be truncated if the collection exists and no error will be raised. If `NO` (or not `YES`), and the collection exists, an error will be raised.
