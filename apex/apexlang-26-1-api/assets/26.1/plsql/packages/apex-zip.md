# APEX_ZIP

Source: `core/wwv_flow_zip.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_ZIP`.

This package allows to compress and to uncompress files and store them in a ZIP file.

Full package contracts: [APEX_ZIP](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_ZIP.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_file (procedure)`

```plsql
procedure add_file (
    p_zipped_blob in out nocopy blob,
    p_file_name   in     varchar2,
    p_content     in     blob );
```

This procedure adds a single file to a zip file. You can call this procedure multiple times to add multiple files to the same zip file. Note: After all files are added, you must call the `APEX_ZIP.FINISH` procedure.

**Parameters**

- `p_zipped_blob`: BLOB containing the zip file.
- `p_file_name`: File name, including path, of the file to be added to the zip file.
- `p_content`: BLOB containing the file.

### `finish (procedure)`

```plsql
procedure finish (
    p_zipped_blob in out nocopy blob );
```

This procedure completes the creation of a zip file after adding files with `APEX_ZIP.ADD_FILE`.

**Parameters**

- `p_zipped_blob`: BLOB containing the zip file.

### `get_dir_entries (function)`

```plsql
function get_dir_entries(
    p_zipped_blob in blob,
    p_only_files  in boolean  default true,
    p_encoding    in varchar2 default null )
    return t_dir_entries;
```

This function returns a table of directory entries containing information about each file in the provided zip file. The returned table of records is indexed by the file names, including the path.

**Parameters**

- `p_zipped_blob`: This is the BLOB containing the zip file.
- `p_only_files`: Only return files, not directories, in the directory listing.
- `p_encoding`: This is the encoding used to zip the file.

**Returns:** A table of directory entries.

### `get_files (function), deprecated`

```plsql
function get_files (
    p_zipped_blob in blob,
    p_only_files  in boolean  default true,
    p_encoding    in varchar2 default null )
    return t_files;
```

This function returns an array of file names, including the path, of a provided zip file that contains a `BLOB`. The `GET_FILES` function is deprecated. The `GET_DIR_ENTRIES` function should be used instead, since it is more efficient, especially for zip…

**Parameters**

- `p_zipped_blob`: This is the BLOB containing the zip file.
- `p_only_files`: If set to TRUE, empty directory entries are not included in the returned array. Otherwise, set to FALSE to include empty directory entries.
- `p_encoding`: This is the encoding used to zip the file.

**Returns:** A collection of file names and path.

**Deprecated:** 21.2

### `get_file_content (function), deprecated`

```plsql
function get_file_content (
    p_zipped_blob in blob,
    p_file_name   in varchar2,
    p_encoding    in varchar2 default null )
    return blob;
```

21.2

**Parameters**

- `p_zipped_blob`: This is the BLOB containing the zip file.
- `p_file_name`: File name, including path, of a file located in the zip file.
- `p_encoding`: Encoding used to zip the file.

**Returns:** BLOB of the file specified in `P_FILE_NAME`.

### `get_file_content (function)`

```plsql
function get_file_content(
    p_zipped_blob in blob,
    p_dir_entry   in t_dir_entry )
    return blob;
```

**Parameters**

- `p_zipped_blob`: This is the BLOB containing the zip file.
- `p_dir_entry`: The directory entry describing the required file.

**Returns:** BLOB of the file specified in the `P_DIR_ENTRY` record.
