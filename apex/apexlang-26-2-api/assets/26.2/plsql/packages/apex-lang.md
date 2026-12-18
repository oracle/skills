# APEX_LANG

Source: `core/htmldb_lang.sql` at `origin/release-26.2` (c343ad76cd); public package spec `HTMLDB_LANG`.

You can use the `APEX_LANG` API to translate messages.

Full package contracts: [APEX_LANG](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_LANG.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `apply_xliff_document (procedure)`

```plsql
procedure apply_xliff_document (
    p_application_id in number,
    p_language       in varchar2,
    p_document       in clob );
```

This procedure applies the specified XLIFF document for the specified language to the translation repository.

**Parameters**

- `p_application_id`: Application ID of the primary application.
- `p_language`: The IANA language code for the existing translation mapping. Examples include `en-us`, `fr-ca`, `ja`,
- `p_document`: The XLIFF document containing the translation.

### `create_language_mapping (procedure)`

```plsql
procedure create_language_mapping(
    p_application_id             in number,
    p_language                   in varchar2,
    p_translation_application_id in number,
    p_direction_right_to_left    in boolean  default null,
    p_image_directory            in varchar2 default null );
```

Use this procedure to create the language mapping for the translation of an application. Translated applications are published as new applications, but are not directly editable in the App Builder. A mapping includes the target application ID and the…

**Parameters**

- `p_application_id`: The ID of the application for which you want to create the language mapping. This is the ID of the primary language application.
- `p_language`: The IANA language code for the mapping. Examples include `en-us`, `fr-ca`, `ja`, `he`.
- `p_translation_application_id`: Unique integer value for the ID of the underlying translated application. This number cannot not end in zero.
- `p_direction_right_to_left`: Specify document direction: - `TRUE` - right-to-left - `FALSE` - left-to-right - `NULL` - default direction of `p_language`.
- `p_image_directory`: Specify the directory where images are stored.

### `create_message (procedure)`

```plsql
procedure create_message(
    p_application_id        in number,
    p_name                  in varchar2,
    p_language              in varchar2,
    p_message_text          in varchar2,
    p_used_in_javascript    in boolean  default false,
    p_comment               in varchar2 default null,
    p_metadata              in clob     default null );
```

Use this procedure to create a translatable text message for the specified application.

**Parameters**

- `p_application_id`: The ID of the application for which you wish to create the translatable text message. This is the ID of the primary language application.
- `p_name`: The name of the translatable text message.
- `p_language`: The IANA language code for the mapping. Examples include `en-us`, `fr-ca`, `ja`, or `he`.
- `p_message_text`: The text of the translatable text message.
- `p_used_in_javascript`: Specify if the message needs to be used directly by JavaScript code (use the `apex.lang` JavaScript API).
- `p_comment`: Developer comments or notes only visible in the App Builder.
- `p_metadata`: Additional data stored alongside the message. Please note: This data is not used by APEX.

### `delete_language_mapping (procedure)`

```plsql
procedure delete_language_mapping(
    p_application_id in number,
    p_language       in varchar2);
```

Use this procedure to delete the language mapping for the translation of an application. This procedure deletes all translated strings in the translation repository for the specified language and mapping.

**Parameters**

- `p_application_id`: The ID of the application for which you want to delete the language mapping. This is the ID of the primary language application.
- `p_language`: The IANA language code for the existing mapping. Examples include `en-us`, `fr-ca`, `ja`, `he`.

### `delete_message (procedure)`

```plsql
procedure delete_message(
    p_id in number );
```

Use this procedure to delete a translatable text message in the specified application.

**Parameters**

- `p_id`: The ID of the text message.

### `emit_language_selector_list (procedure)`

```plsql
procedure emit_language_selector_list;
```

This procedure determines which languages the current application is translated into and prints the language selector. You can use this procedure from a PL/SQL region to include the language selector.

**Example**

```plsql
begin
apex_lang.emit_language_selector_list;
end;
```

### `export_text_messages (function)`

```plsql
function export_text_messages (
    p_application_id number,
    p_lang_code      varchar2,
    p_format         t_export_format default c_export_format_xliff )
    return clob;
```

Returns a file containing text messages for translation for the language code supplied

**Returns:** A clob containing file in the format supplied.

### `export_text_messages (function)`

```plsql
function export_text_messages (
    p_application_id number,
    p_format         t_export_format default c_export_format_xliff )
    return blob;
```

This function returns a zip file containing translation files for each translation mapping in the format supplied

**Returns:** Blob containing a zip file.

### `get_language_selector_list (function)`

```plsql
function get_language_selector_list
   return varchar2;
```

This function determines which languages the current application is translated into and returns the language selector as an HTML snippet. You can use this function in a Dynamic Content region to include the language selector.

**Returns:** This function returns the language selector as an HTML snippet.

**Example**

```plsql
declare
l_content varchar2;
begin
l_content := apex_lang.get_language_selector_list;
return l_content;
end;
```

### `get_message (function)`

```plsql
function get_message (
    p_name           in varchar2,
    p_params         in wwv_flow_t_varchar2 default wwv_flow_t_varchar2(),
    p_lang           in varchar2            default null,
    p_application_id in number              default null )
    return varchar2;
```

Use this function to translate text strings (or messages) generated from PL/SQL stored procedures, functions, triggers, packaged procedures, and functions.

**Parameters**

- `p_name`: Name of the message as defined in Text Messages under Shared Components of your application in Oracle APEX.
- `p_params`: List of parameter name value pairs to correspond to `%my_name %my_age` placeholders in the text message. They will get replaced by the value of the named parameter processed left to right.
- `p_lang`: Language code for the message to be retrieved. If not specified, APEX uses the current language for the user as defined in the 'Application Language Derived From' attribute.
- `p_application_id`: Used to specify the application ID within the current workspace that owns the translated message you wish to return. Useful when coding packages that might be called outside of the scope of APEX such as packages called…

### `get_xliff_document (function)`

```plsql
function get_xliff_document (
    p_application_id         in number,
    p_page_id                in number  default null,
    p_language               in varchar2,
    p_only_modified_elements in boolean default false )
    return clob;
```

This function returns the XLIFF document for the specified language.

**Parameters**

- `p_application_id`: Application ID of the primary application.
- `p_page_id`: (Optional) Page ID if the XLIFF document must only contain the specified page.
- `p_language`: The IANA language code for the existing translation mapping. Examples include `en-us`, `fr-ca`, `ja`, `he`.
- `p_only_modified_elements`: Choose to export all translatable elements of the application or only those elements which are new or have been updated.

### `import_text_messages (procedure)`

```plsql
procedure import_text_messages (
    p_application_id number,
    p_file           clob,
    p_format         t_export_format default c_export_format_xliff  );
```

This function imports text messages for an application for the language and format supplied.

### `import_text_messages (procedure)`

```plsql
procedure import_text_messages (
    p_application_id  number,
    p_zip_file blob );
```

This function imports text messages for an application for all files contained in the zip supplied

### `lang (function)`

```plsql
function lang (
   p_primary_text_string       in varchar2 default null,
   p0                          in varchar2 default null,
   p1                          in varchar2 default null,
   p2                          in varchar2 default null,
   p3                          in varchar2 default null,
   p4                          in varchar2 default null,
   p5                          in varchar2 default null,
   p6                          in varchar2 default null,
   p7                          in varchar2 default null,
   p8                          in varchar2 default null,
   p9                          in varchar2 default null,
   p_primary_language          in varchar2 default null)
   return varchar2
   ;
```

Use this function to return a translated text string for translations defined in dynamic translations.

**Parameters**

- `p_primary_text_string`: Text string of the primary language. This is the value of the Translate From Text in the dynamic translation. p0 ... p9: Dynamic substitution value: `p0` corresponds to `%0` in the translation string; `p1` corresponds…
- `p_primary_language`: Language code for the message to be retrieved. If not specified, Oracle APEX uses the current language for the user as defined in the Application Language Derived From attribute. See also Specifying the Primary…

**Example**

```plsql
begin
select apex_lang.lang(color)
from my_colors
end;
```

### `message (function), deprecated`

```plsql
function message (
    p_name                      in varchar2 default null,
    p0                          in varchar2 default null,
    p1                          in varchar2 default null,
    p2                          in varchar2 default null,
    p3                          in varchar2 default null,
    p4                          in varchar2 default null,
    p5                          in varchar2 default null,
    p6                          in varchar2 default null,
    p7                          in varchar2 default null,
    p8                          in varchar2 default null,
    p9                          in varchar2 default null,
    p_lang                      in varchar2 default null,
    p_application_id            in number default null)
    return varchar2
    ;
```

24.2 This functionality is deprecated. Please use `apex_lang.get_message` instead. You should no longer use this feature since it may be removed in future releases. Use this function to translate…

**Parameters**

- `p_name`: Name of the message as defined in Text Messages under Shared Components of your application in Oracle APEX. p0 ... p9: Dynamic substitution value: `p0` corresponds to `%0` in the translation string; `p1` corresponds to…
- `p_lang`: Language code for the message to be retrieved. If not specified, APEX uses the current language for the user as defined in the 'Application Language Derived From' attribute. See also Specifying the Primary Language for…
- `p_application_id`: Used to specify the application ID within the current workspace that owns the translated message you wish to return. Useful when coding packages that might be called outside of the scope of APEX, such as packages…

### `message_p (procedure)`

```plsql
procedure message_p (
    p_name                      in varchar2 default null,
    p0                          in varchar2 default null,
    p1                          in varchar2 default null,
    p2                          in varchar2 default null,
    p3                          in varchar2 default null,
    p4                          in varchar2 default null,
    p5                          in varchar2 default null,
    p6                          in varchar2 default null,
    p7                          in varchar2 default null,
    p8                          in varchar2 default null,
    p9                          in varchar2 default null,
    p_lang                      in varchar2 default null,
    p_application_id            in number   default null)
    ;
```

Print a message from the message repository. p_name - name of message to be printed p0 - p9 - substitution parameters that replace text strings %0 through %9 p_lang - optional parameter to override the language p_application_id - optional parameter for a…

### `publish_application (procedure)`

```plsql
procedure publish_application(
    p_application_id           in number,
    p_language                 in varchar2,
    p_new_trans_application_id in number default null );
```

Use this procedure to publish the translated version of an application. This procedure creates an underlying, hidden replica of the primary application and merges the strings from the translation repository in this new application. Perform a seed and publish…

**Parameters**

- `p_application_id`: The ID of the application for which you want to publish and create the translated version. This is the application ID of the primary application.
- `p_language`: The IANA language code for the existing translation mapping. Examples include `en-us`, `fr-ca`, `ja`.
- `p_new_trans_application_id`: (Optional) Specifies a new application ID for the language being published. When provided, it updates the existing language mapping with the new application ID.

### `seed_translations (procedure)`

```plsql
procedure seed_translations(
    p_application_id in number,
    p_language       in varchar2 );
```

This procedure seeds the translation repository for the specified application and language. This procedure populates the translation repository with all of the new, updated, and removed translatable strings from your application. Perform a seed and publish…

**Parameters**

- `p_application_id`: The ID of the application for which you want to update the translation repository. This is the ID of the primary language application.
- `p_language`: The IANA language code for the existing translation mapping. Examples include `en-us`, `fr-ca`, `ja`, `he`.

### `update_language_mapping (procedure)`

```plsql
procedure update_language_mapping(
    p_application_id             in number,
    p_language                   in varchar2,
    p_new_trans_application_id   in number);
```

Use this procedure to update the language mapping for the translation of an application. Translated applications are published as new applications, but are not directly editable in the App Builder.

**Parameters**

- `p_application_id`: The ID of the application for which you want to update the language mapping. This is the ID of the primary language application.
- `p_language`: The IANA language code for the existing mapping. Examples include `en-us`, `fr-ca`, `ja`, `he`. The language of the mapping cannot be updated with this procedure, only the new translation application ID.
- `p_new_trans_application_id`: New unique integer value for the ID of the underlying translated application. This number cannot end in 0.

### `update_message (procedure)`

```plsql
procedure update_message(
    p_id           in number,
    p_message_text in varchar2 );
```

**Parameters**

- `p_id`: The ID of the text message.
- `p_message_text`: The new text for the translatable text message.

### `update_message (procedure)`

```plsql
procedure update_message (
    p_id                 in number,
    p_name               in varchar2,
    p_language           in varchar2,
    p_message_text       in varchar2,
    p_used_in_javascript in boolean,
    p_metadata           in clob,
    p_comment            in varchar2 );
```

**Parameters**

- `p_id`: The ID of the text message to be updated.
- `p_name`: The name of the translatable text message.
- `p_language`: The IANA language code for the mapping. Examples include `en-us`, `fr-ca`, `ja`, or `he`.
- `p_message_text`: The text of the translatable text message.
- `p_used_in_javascript`: Specify if the message needs to be used directly by JavaScript code (use the `apex.lang` JavaScript API).
- `p_comment`: Developer comments or notes only visible in the App Builder.
- `p_metadata`: Additional data stored alongside with the message. Note**: This data is **not** used by APEX.

### `update_translated_string (procedure)`

```plsql
procedure update_translated_string(
    p_id       in number,
    p_language in varchar2,
    p_string   in varchar2);
```

Use this procedure to update a translated string in the seeded translation repository.

**Parameters**

- `p_id`: The ID of the string in the translation repository.
- `p_language`: The IANA language code for the existing translation mapping. Examples include `en-us`, `fr-ca`, `ja`, `he`. The language of the mapping cannot be updated with this procedure, only the new translation application ID.
- `p_string`: The new value for the string in the translation repository.
