# APEX_STRING_UTIL

Source: `core/wwv_flow_string_util.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_STRING_UTIL`.

The `APEX_STRING_UTIL` package provides additional string related utilities.

Full package contracts: [APEX_STRING_UTIL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_STRING_UTIL.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `diff (function)`

```plsql
function diff (
    p_left    in wwv_flow_t_varchar2,
    p_right   in wwv_flow_t_varchar2,
    p_context in pls_integer default 3 )
    return wwv_flow_t_varchar2;
```

This function computes the difference between tables of lines. The implementation uses the default version of the longest common subexpression algorithm, without any optimizations. It is not intended for very large inputs. The output is similar to the…

**Parameters**

- `p_left`: The lines in the "left" table.
- `p_right`: The lines in the "right" table.
- `p_context`: The number of same lines after each diff that should also be returned (default 3).

**Returns:** A table of varchar2, where the first character denotes the type of diff: - "@": Line numbers on left and right hand side. - " ": Context, left and right hand side are equal. - "-": Line is in left hand side, but not in right hand side. -…

### `find_email_addresses (function)`

```plsql
function find_email_addresses (
    p_string in varchar2 )
    return wwv_flow_t_varchar2;
```

This function finds all email addresses in the given input string.

**Parameters**

- `p_string`: The input string.

**Returns:** An array of email addresses, without duplicates.

### `find_email_from (function)`

```plsql
function find_email_from (
    p_string in varchar2 )
    return varchar2;
```

Finds first occurrence of "From: " and the first email after the "From:".

**Parameters**

- `p_string`: The input string.

**Returns:** The from address.

### `find_email_subject (function)`

```plsql
function find_email_subject (
    p_string in varchar2 )
    return varchar2;
```

This function finds the subject text in a given email string.

**Parameters**

- `p_string`: The input string.

**Returns:** The subject line.

### `find_identifiers (function)`

```plsql
function find_identifiers (
     p_string in varchar2,
     p_prefix in varchar2 )
     return wwv_flow_t_varchar2;
```

Given an identifier's prefix, this function finds the identifiers including consecutive numbers following. The search is case insensitive, it also ignores white space and special characters.

**Parameters**

- `p_string`: The input string.
- `p_prefix`: The identifier prefix.

**Returns:** An array of identifiers present in a string.

### `find_links (function)`

```plsql
function find_links (
    p_string     in varchar2,
    p_https_only in boolean  default false )
    return wwv_flow_t_varchar2;
```

This function finds `https` and `http` hypertext links within text. The case of the URL is preserved, the protocol is returned in lower case.

**Parameters**

- `p_string`: The input string.
- `p_https_only`: If `TRUE` (default `FALSE`), only return `https://` links.

**Returns:** An array of links.

### `find_phrases (function)`

```plsql
function find_phrases (
    p_phrases in wwv_flow_t_varchar2,
    p_string  in varchar2 )
    return wwv_flow_t_varchar2;
```

This function finds the occurrences of `p_string` in `p_phrase` return in an array. The search is case insensitive, it also ignores white space and special characters.

**Parameters**

- `p_phrases`: A table of phrases.
- `p_string`: The input string.

**Returns:** An array of phrases that were found, without duplicates.

### `find_tags (function)`

```plsql
function find_tags (
    p_string          in varchar2,
    p_prefix          in varchar2 default '#',
    p_exclude_numeric in boolean  default true )
    return wwv_flow_t_varchar2;
```

This function finds all strings identified by a tag prefix. The search is case insensitive, it also ignores white space and special characters. This function searches for a tag prefix (such as `#`) at the start of a string or within the text after a space.…

**Parameters**

- `p_string`: The input string. Max 32765 bytes.
- `p_prefix`: The tag prefix (default `#`).
- `p_exclude_numeric`: If `TRUE` (the default), exclude values that only contain the tag prefix and digits.

**Returns:** The found tags, in upper case.

### `get_domain (function)`

```plsql
function get_domain (
    p_string in varchar2 )
    return varchar2;
```

This function extracts a domain from a link or email.

**Parameters**

- `p_string`: The input string.

**Returns:** A domain from a URL or email.

### `get_file_extension (function)`

```plsql
function get_file_extension (
    p_filename      in varchar2 )
    return varchar2;
```

This function returns a file name's extension.

**Parameters**

- `p_filename`: The filename.

**Returns:** The file name's extension in lower case.

### `get_slug (function)`

```plsql
function get_slug (
    p_string      in varchar2,
    p_hash_length in pls_integer default 0 )
    return varchar2;
```

Use this function to convert the input string to a "-" separated string, with special characters removed. The returned string contains a maximum of 255 characters in total, including hash (if requested).

**Parameters**

- `p_string`: The input string.
- `p_hash_length`: If > 0 (default `0`), append a hash of the current timestamp to make the result unique.

### `phrase_exists (function)`

```plsql
function phrase_exists (
    p_phrase in varchar2,
    p_string in varchar2 )
    return boolean;
```

This function returns whether the given phrase is in `p_string`. The search is case insensitive and also ignores white space and special characters.

**Parameters**

- `p_phrase`: The given phrase.
- `p_string`: The input string.

**Returns:** `TRUE` if the phrase was found, `FALSE` otherwise.

### `replace_whitespace (function)`

```plsql
function replace_whitespace (
    p_string               in varchar,
    p_original_find        in varchar2 default null,
    p_whitespace_character in varchar2 default '|')
    return varchar2;
```

Copyright (c) 1999, 2025, Oracle and/or its affiliates. Filename: wwv_flow_string_util.sql The `APEX_STRING_UTIL` package provides additional string related utilities. ! RUNTIME DEPLOYMENT: YES ! PUBLIC: YES Modified: cneumuel 12/10/2019 - Created This…

**Parameters**

- `p_string`: The input string.
- `p_original_find`: A set of characters that were already found in a preceding search operation.
- `p_whitespace_character`: The separator character.

**Returns:** The input string in lower case, with all special characters replaced.

### `to_display_filesize (function)`

```plsql
function to_display_filesize (
    p_size_in_bytes in number )
    return varchar2;
```

This function returns a friendly file size, given a size in bytes.

**Parameters**

- `p_size_in_bytes`: The input size in bytes.

**Returns:** The file size with a unit, e.g. 5.1MB or 6GB.
