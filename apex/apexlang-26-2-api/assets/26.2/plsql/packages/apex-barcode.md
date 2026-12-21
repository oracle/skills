# APEX_BARCODE

Source: `core/wwv_flow_barcode_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_BARCODE_API`.

The `APEX_BARCODE` package contains the implementation to generate different types of barcode. The supported output types are `SVG` value or `PNG` File `BLOB`.

Full package contracts: [APEX_BARCODE](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_BARCODE.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `get_code128_png (function)`

```plsql
function get_code128_png(
    p_value             in varchar2,
    p_scale             in number   default c_default_scale,
    p_foreground_color  in varchar2 default c_default_foreground_color,
    p_background_color  in varchar2 default null )
    return blob;
```

This function generates a Code 128 barcode, configured according to the specified options, and returns a `BLOB` in PNG format.

**Parameters**

- `p_value`: Value to be encoded into the Code 128 barcode.
- `p_scale`: Makes the original PNG `p_scale` times larger (integer 1-10). Defaults to 1. The original size is determined by the input length.
- `p_foreground_color`: Foreground color. Must be in hex code. Defaults to #000000.
- `p_background_color`: Background color. Must be in hex code. Defaults to `NULL` (transparent).

**Returns:** Returns the Code 128 barcode PNG Image file.

### `get_code128_svg (function)`

```plsql
function get_code128_svg(
    p_value             in varchar2,
    p_size              in number   default c_default_size,
    p_foreground_color  in varchar2 default c_default_foreground_color,
    p_background_color  in varchar2 default null )
    return clob;
```

This function generates a Code 128 barcode, configured according to the specified options, and returns a `CLOB` in SVG format.

**Parameters**

- `p_value`: Value to be encoded into the Code 128 barcode.
- `p_size`: Size of the Code 128 barcode (in pixels). Defaults to 256px.
- `p_foreground_color`: Foreground color. Must be in hex code. Defaults to #000000.
- `p_background_color`: Background color. Must be in hex code. Defaults to `NULL` (transparent).

**Returns:** Returns the SVG value of the Code 128 barcode.

### `get_ean8_png (function)`

```plsql
function get_ean8_png(
    p_value             in varchar2,
    p_scale             in number   default c_default_scale,
    p_foreground_color  in varchar2 default c_default_foreground_color,
    p_background_color  in varchar2 default null )
    return blob;
```

This function generates an EAN 8 barcode, configured according to the specified options, and returns a `BLOB` in PNG format.

**Parameters**

- `p_value`: Value to be encoded into the EAN 8 barcode. Format is digits only with a maximum of 8 digits.
- `p_scale`: Makes the original PNG `p_scale` times larger (integer 1-10). Defaults to 1. The original size is determined by the input length.
- `p_foreground_color`: Foreground color. Must be in hex code. Defaults to #000000.
- `p_background_color`: Background color. Must be in hex code. Defaults to `NULL` (transparent).

**Returns:** Returns the EAN 8 barcode PNG Image file. Raises: APEX_BARCODE_API.NUMERIC_INPUT_ERROR: when `p_value` exceeds 8 digits.

### `get_ean8_svg (function)`

```plsql
function get_ean8_svg(
    p_value             in varchar2,
    p_size              in number   default c_default_size,
    p_foreground_color  in varchar2 default c_default_foreground_color,
    p_background_color  in varchar2 default null )
    return clob;
```

This function generates an EAN 8 barcode, configured according to the specified options, and returns a `CLOB` in SVG format.

**Parameters**

- `p_value`: Value to be encoded into the EAN 8 Barcode. Format is digits only, with a maximum of 8 digits.
- `p_size`: Size of the EAN 8 Barcode (in pixels). Defaults to 256px.
- `p_foreground_color`: Foreground color. Must be in hex code. Defaults to #000000.
- `p_background_color`: Background color. Must be in hex code. Defaults to `NULL` (transparent).

**Returns:** The SVG value of the EAN 8 barcode. Raises: APEX_BARCODE_API.NUMERIC_INPUT_ERROR: when `p_value` exceeds 8 digits.

### `get_qrcode_png (function)`

```plsql
function get_qrcode_png(
    p_value             in varchar2,
    p_scale             in number         default c_default_scale,
    p_quiet             in number         default c_default_quiet,
    p_eclevel           in t_eclevel_type default c_default_eclevel,
    p_foreground_color  in varchar2       default c_default_foreground_color,
    p_background_color  in varchar2       default null )
    return blob;
```

This function generates a QR code, configured according to the specified options and returns a `BLOB` in PNG format.

**Parameters**

- `p_value`: Value to be encoded into the QR code.
- `p_scale`: Makes the original PNG `p_scale` times larger (integer 1-10). Defaults to 1. The original size is determined by the input length.
- `p_quiet`: Blank area (positive integer value) around the QR code used to help the scanners clearly distinguish the QR code from its surroundings for good scannability. Defaults to 1.
- `p_eclevel`: The error correction level (possible values: 'L', 'M', 'Q', 'H'). Defaults to `c_eclevel_type_high`. The level determines the percentage of the total QR code that is allowed to be dirty or damaged without being unable…
- `p_foreground_color`: Foreground color. Must be in hex code. Defaults to #000000.
- `p_background_color`: Background color. Must be in hex code. Defaults to `NULL` (transparent).

**Returns:** Returns the QR code PNG Image file.

### `get_qrcode_svg (function)`

```plsql
function get_qrcode_svg(
    p_value             in varchar2,
    p_size              in number         default c_default_size,
    p_quiet             in number         default c_default_quiet,
    p_eclevel           in t_eclevel_type default c_default_eclevel,
    p_foreground_color  in varchar2       default c_default_foreground_color,
    p_background_color  in varchar2       default null )
    return clob;
```

This function generates a QR code, configured according to the specified options, and returns a `CLOB` in SVG format.

**Parameters**

- `p_value`: Value to be encoded into the QR code.
- `p_size`: Size of the QR code (in pixels). Defaults to 256px.
- `p_foreground_color`: Foreground color. Must be in hex code. Defaults to #000000.
- `p_background_color`: Background color. Must be in hex code. Defaults to `NULL` (transparent).
- `p_quiet`: Blank area (positive integer value) around the QR code used to help the scanners clearly distinguish the QR code from its surroundings for good scannability. Defaults to 1.
- `p_eclevel`: The error correction level (possible values: 'L', 'M', 'Q', 'H'). Defaults to `c_eclevel_type_high`. The level determines the percentage of the total QR code that is allowed to be dirty or damaged without being unable…

**Returns:** Returns the SVG value of the QR code.
