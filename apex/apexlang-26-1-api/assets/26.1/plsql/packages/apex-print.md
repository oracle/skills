# APEX_PRINT

Source: `core/wwv_flow_print_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_PRINT_API`.

The `APEX_PRINT` package provides APIs to invoke remote print servers and generate documents based on templates and data.

Full package contracts: [APEX_PRINT](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_PRINT.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `generate_document (function)`

```plsql
function generate_document(
    p_data              in clob,
    p_template          in blob,
    p_template_type     in t_template_type  default c_template_docx,
    p_output_type       in t_output_type    default c_output_pdf,
    p_output_password   in varchar2         default null )
    return blob;
```

**Parameters**

- `p_data`: Data for the document. Currently JSON format only.
- `p_template`: Contents of the template.
- `p_template_type`: Type of the template.
- `p_output_type`: The type of document.
- `p_output_password`: The password to needed to open the generated document. PDF only.

**Returns:** A BLOB containing the generated document

### `generate_document (function)`

```plsql
function generate_document(
    p_application_id            in number,
    p_report_query_static_id    in varchar2,
    p_report_layout_static_id   in varchar2         default null,
    p_output_type               in t_output_type    default c_output_pdf,
    p_output_password           in varchar2         default null )
    return blob;
```

**Parameters**

- `p_application_id`: Defines the application ID of the report layout.
- `p_report_query_static_id`: Static ID of the report query (stored under application's Shared Components).
- `p_report_layout_static_id`: Static ID of the report layout (stored under application's Shared Components).
- `p_output_type`: Defines the document format, see `t_output_type` for the available types.
- `p_output_password`: The password to needed to open the generated document. PDF only.

**Returns:** BLOB containing the generated document

### `generate_document (function)`

```plsql
function generate_document(
    p_application_id            in number,
    p_data                      in clob,
    p_report_layout_static_id   in varchar2,
    p_output_type               in t_output_type    default c_output_pdf,
    p_output_password           in varchar2         default null )
    return blob;
```

**Parameters**

- `p_application_id`: Defines the application ID of the report layout.
- `p_data`: Report data. The format depends on the type of print server that is used.
- `p_report_layout_static_id`: Static ID of the report layout (stored under application's Shared Components).
- `p_output_type`: Defines the document format. See `t_output_type` for the available types.
- `p_output_password`: The password to needed to open the generated document. PDF only.

**Returns:** BLOB containing the generated document.

### `generate_document (function)`

```plsql
function generate_document(
    p_data              in clob,
    p_template_id       in number,
    p_output_type       in t_output_type    default c_output_pdf,
    p_output_password   in varchar2         default null )
    return blob;
```

**Parameters**

- `p_data`: Data for the document. Currently JSON format only.
- `p_template_id`: ID of the the template.
- `p_output_type`: The type of document. Currently only c_output_pdf.
- `p_output_password`: The password to needed to open the generated document. PDF only.

### `generate_document (function)`

```plsql
function generate_document(
    p_data                  in clob,
    p_template_type         in t_template_type,
    p_template_bucket       in varchar2,
    p_template_namespace    in varchar2,
    p_template_object       in varchar2,
    p_output_type           in t_output_type    default c_output_pdf,
    p_output_password       in varchar2         default null )
    return blob;
```

**Parameters**

- `p_data`: Data for the document. Currently JSON format only.
- `p_template_type`: Type of the template.
- `p_template_bucket`: Name of the Object Storage bucket.
- `p_template_namespace`: Object Storage namespace.
- `p_template_object`: Name of the Template Object in Object Storage.
- `p_output_type`: The type of document.
- `p_output_password`: The password to needed to open the generated document. PDF only.

### `generate_document (function)`

```plsql
function generate_document(
    p_application_id            in number,
    p_report_query_static_id    in varchar2,
    p_template_type             in t_template_type,
    p_template_bucket           in varchar2,
    p_template_namespace        in varchar2,
    p_template_object           in varchar2,
    p_output_type               in t_output_type    default c_output_pdf,
    p_output_password           in varchar2         default null )
    return blob;
```

**Parameters**

- `p_application_id`: Defines the application ID of the report query.
- `p_report_query_static_id`: Static ID of the report query (stored under application's Shared Components).
- `p_template_type`: Type of the template.
- `p_template_bucket`: Name of the Object Storage bucket.
- `p_template_namespace`: Object Storage namespace.
- `p_template_object`: Name of the Template Object in Object Storage.
- `p_output_type`: The type of document.
- `p_output_password`: The password to needed to open the generated document. PDF only.

### `remove_template (procedure)`

```plsql
procedure remove_template(
    p_template_id in number );
```

This procedure removes a template from OCI Object Storage. Can only be used when Oracle Document Generator Pre-built Function is configured as print server in the instance. To be used in combination with `APEX_PRINT.UPLOAD_TEMPLATE` to generate documents…

**Parameters**

- `p_template_id`: ID of the template.

### `upload_template (function)`

```plsql
function upload_template(
    p_template      in blob,
    p_template_type in t_template_type  default c_template_docx )
    return number;
```

This function uploads a template to OCI Object Storage and returns it corresponding ID. Can only be used when Oracle Document Generator Pre-built Function is configured as print server in the instance. To be used in combination with the…

**Parameters**

- `p_template`: Content of the template.
- `p_template_type`: Type of the template.

**Returns:** A number containing the unique ID to reference the template in future calls.
