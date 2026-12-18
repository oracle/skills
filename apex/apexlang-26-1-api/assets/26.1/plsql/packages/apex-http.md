# APEX_HTTP

Source: `core/wwv_http.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_HTTP`.

The `APEX_HTTP` package is for HTP responses. It provides APIs to download files. Note: Any previous output to the HTP buffer will be cleared. After the call, `APEX_APPLICATION.STOP_APEX_ENGINE` will be called.

Full package contracts: [APEX_HTTP](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_HTTP.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `download (procedure)`

```plsql
procedure download (
    p_blob              in out nocopy   blob,
    p_content_type      in              varchar2,
    p_filename          in              varchar2     default null,
    p_is_inline         in              boolean      default false );
```

Copyright (c) 2024, 2025, Oracle and/or its affiliates. The `APEX_HTTP` package is for HTP responses. It provides APIs to download files. Note: Any previous output to the HTP buffer will be cleared. After the call, `APEX_APPLICATION.STOP_APEX_ENGINE` will be called. Filename: wwv_http.sql Clears any previous output to…

**Parameters**

- `p_blob`: The BLOB value to download.
- `p_content_type`: The mime type of the file.
- `p_filename`: Name of the file.
- `p_is_inline`: If `FALSE` (the default), the browser displays a file download dialog to save the file. If `TRUE`, displays the file inline in the browser window.

### `download (procedure)`

```plsql
procedure download (
    p_clob              in out nocopy   clob,
    p_content_type      in              varchar2,
    p_filename          in              varchar2     default null,
    p_is_inline         in              boolean      default false );
```

**Parameters**

- `p_clob`: The CLOB value to download.
- `p_content_type`: The mime type of the file.
- `p_filename`: Name of the file.
- `p_is_inline`: If `FALSE` (the default), the browser displays a file download dialog to save the file. If `TRUE`, displays the file inline in the browser window.
