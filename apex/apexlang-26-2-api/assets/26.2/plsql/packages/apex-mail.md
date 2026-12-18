# APEX_MAIL

Source: `core/wwv_flow_mail_api.sql` at `origin/release-26.2` (c343ad76cd); public package spec `WWV_FLOW_MAIL_API`.

You can use the `APEX_MAIL` package to send an email from an Oracle APEX application. This package is built on top of the Oracle supplied `UTL_SMTP` package. Because of this dependence, the `UTL_SMTP` package must be…

Full package contracts: [APEX_MAIL](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/APEX_MAIL.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `add_attachment (procedure)`

```plsql
procedure add_attachment (
    p_mail_id    in number,
    p_attachment in blob,
    p_filename   in varchar2,
    p_mime_type  in varchar2,
    p_content_id in varchar2 default null );
```

Adding Attachments Note: Be aware that automatic displaying of inlined images may not be supported by all email clients.

**Parameters**

- `p_mail_id`: The numeric ID associated with the email. This is the numeric identifier returned from the call to `APEX_MAIL.SEND` to compose the email body.
- `p_attachment`: A `BLOB` variable containing the binary content to be attached to the email message.
- `p_filename`: The filename associated with the email attachment.
- `p_mime_type`: A valid MIME type (or Internet media type) to associate with the email attachment.
- `p_content_id`: An optional identifier for the attachment. If this is non-null then the file will be attached inline. That attachment may then be referenced in the HTML of the email body by using the `cid:`

### `add_attachment (procedure)`

```plsql
procedure add_attachment (
    p_mail_id    in number,
    p_attachment in clob,
    p_filename   in varchar2,
    p_mime_type  in varchar2 );
```

**Parameters**

- `p_mail_id`: The numeric ID associated with the email. This is the numeric identifier returned from the call to `APEX_MAIL.SEND` to compose the email body.
- `p_attachment`: A `CLOB` variable containing the text content to be attached to the email message.
- `p_filename`: The filename associated with the email attachment.
- `p_mime_type`: A valid MIME type (or Internet media type) to associate with the email attachment.

### `get_images_url (function)`

```plsql
function get_images_url return varchar2;
```

This function gets the URL image prefix if the instance setting "Oracle APEX Images URL" is set. This can be used to include Oracle APEX instance images in the email.

### `get_instance_url (function)`

```plsql
function get_instance_url return varchar2;
```

This function gets the instance URL if an email includes a link to an Oracle APEX instance. Note: This function requires that the APEX Instance URL parameter is set on the Manage Instance, Instance Settings page in the Email section in Administration Services.

### `prepare_template (procedure)`

```plsql
procedure prepare_template (
    p_static_id          in     varchar2,
    p_placeholders       in     clob,
    p_application_id     in     number default wwv_flow_security.g_flow_id,
    p_subject               out varchar2,
    p_html                  out clob,
    p_text                  out clob,
    p_language_override  in     varchar2   default null );
```

Procedure to return a formatted message based on an email template where the placeholders specified as JSON string are substituted.

**Parameters**

- `p_static_id`: The identifier which was specified when the template was created in the App Builder.
- `p_placeholders`: A JSON formatted string containing name/value pairs specifying values for the placeholders to be replaced in the email template.
- `p_application_id`: Application ID where the email template is defined. Defaults to the current application (if called from within an application).
- `p_subject`: The subject line generated from the template, after any placeholders and substitutions have been made.
- `p_html`: The HTML code for the message after placeholders have been replaced.
- `p_text`: The plain text of the message after placeholders have been replaced.
- `p_language_override`: Language of a translated template to use. Use a language code like "en", "fr" or "de-at" here. An application translation for this language must exist, otherwise the argument will be ignored.

### `push_queue (procedure)`

```plsql
procedure push_queue (
    p_smtp_hostname in varchar2 default null,
    p_smtp_portno   in varchar2 default null );
```

Oracle APEX stores unsent email messages in the `APEX_MAIL_QUEUE` dictionary view. You can manually deliver mail messages stored in this queue to the SMTP gateway by invoking the `APEX_MAIL.PUSH_QUEUE` procedure. Oracle APEX logs successfully submitted… Note: These parameter values are provided for backward…

**Parameters**

- `p_smtp_hostname`: SMTP gateway host name.
- `p_smtp_portno`: SMTP gateway port number.

### `send (procedure)`

```plsql
procedure send (
    p_to        in varchar2,
    p_from      in varchar2,
    p_body      in varchar2,
    p_body_html in varchar2 default null,
    p_subj      in varchar2 default null,
    p_cc        in varchar2 default null,
    p_bcc       in varchar2 default null,
    p_replyto   in varchar2 default null );
```

Copyright (c) 2012, 2024, Oracle and/or its affiliates. You can use the `APEX_MAIL` package to send an email from an Oracle APEX application. This package is built on top of the Oracle supplied `UTL_SMTP` package. Because of this dependence, the `UTL_SMTP`… Note: The `APEX_MAIL` package may be used from outside the…

**Parameters**

- `p_to`: Valid email address to which the email is sent (required). For multiple email addresses, use a comma-separated list.
- `p_from`: Email address from which the email is sent (required). This email address must be a valid address. Otherwise, the message is not sent. Please note: If an instance administrator has already defined a 'Default Email From…
- `p_body`: Body of the email in plain text, not HTML (required). If a value is passed to `p_body_html`, then this is the only text the recipient sees. If a value is not passed to `p_body_html`, then this text only displays for…
- `p_body_html`: Body of the email in HTML format. This must be a full HTML document including the <html> and <body> tags. A single line cannot exceed 1000 characters without a carriage return or line feed (CRLF).
- `p_subj`: Subject of the email.
- `p_cc`: Valid email addresses to which the email is copied. For multiple email addresses, use a comma-separated list.
- `p_bcc`: Valid email addresses to which the email is blind copied. For multiple email addresses, use a comma-separated list.
- `p_replyto`: Specify a valid email address to instruct recipient's email client to send human-generated replies to this address rather than the address specified in `p_from`.

### `send (procedure)`

```plsql
procedure send (
    p_to        in varchar2,
    p_from      in varchar2,
    p_body      in clob,
    p_body_html in clob     default null,
    p_subj      in varchar2 default null,
    p_cc        in varchar2 default null,
    p_bcc       in varchar2 default null,
    p_replyto   in varchar2 default null );
```

**Parameters**

- `p_to`: Valid email address to which the email is sent (required). For multiple email addresses, use a comma-separated list.
- `p_from`: Email address from which the email is sent (required). This email address must be a valid address. Otherwise, the message is not sent. Please note: If an instance administrator has already defined a 'Default Email From…
- `p_body`: Body of the email in plain text, not HTML (required). If a value is passed to `p_body_html`, then this is the only text the recipient sees. If a value is not passed to `p_body_html`, then this text only displays for…
- `p_body_html`: Body of the email in HTML format. This must be a full HTML document including the <html> and <body> tags. A single line cannot exceed 1000 characters without a carriage return or line feed (CRLF).
- `p_subj`: Subject of the email.
- `p_cc`: Valid email addresses to which the email is copied. For multiple email addresses, use a comma-separated list.
- `p_bcc`: Valid email addresses to which the email is blind copied. For multiple email addresses, use a comma-separated list.
- `p_replyto`: Specify a valid email address to instruct recipient's email client to send human-generated replies to this address rather than the address specified in `p_from`.

### `send (procedure)`

```plsql
procedure send (
    p_template_static_id in varchar2,
    p_placeholders       in clob,
    p_to                 in varchar2,
    p_cc                 in varchar2 default null,
    p_bcc                in varchar2 default null,
    p_from               in varchar2 default null,
    p_replyto            in varchar2 default null,
    p_application_id     in number   default wwv_flow_security.g_flow_id,
    p_language_override  in varchar2 default null );
```

**Parameters**

- `p_template_static_id`: Static identifier string, used to identify the shared component email template.
- `p_placeholders`: JSON string representing the placeholder names along with the values, to be substituted.
- `p_to`: (Required) Valid email address to which the email is sent. For multiple email addresses, use a comma-separated list.
- `p_cc`: Valid email addresses to which the email is copied. For multiple email addresses, use a comma-separated list.
- `p_bcc`: Valid email addresses to which the email is blind copied. For multiple email addresses, use a comma-separated list.
- `p_from`: This must be a valid email address from which the email is sent. If `p_from` is not provided: the 'Application Email From Address' will be used (if provided under 'Application Definition') else, `p_replyto` will be…
- `p_replyto`: Specify a valid email address to instruct recipient's email client to send human-generated replies to this address rather than the address specified in `p_from`.
- `p_application_id`: Application ID where the email template is defined. Defaults to the current application (if called from within an application).
- `p_language_override`: language of a translated template to use. Use a language code like "en", "fr" or "de-at" here. An application translation for this language must exist, otherwise the argument is being ignored.

### `send (function)`

```plsql
function send (
    p_to        in varchar2,
    p_from      in varchar2,
    p_body      in varchar2,
    p_body_html in varchar2 default null,
    p_subj      in varchar2 default null,
    p_cc        in varchar2 default null,
    p_bcc       in varchar2 default null,
    p_replyto   in varchar2 default null )
    return number;
```

**Parameters**

- `p_to`: Valid email address to which the email is sent (required). For multiple email addresses, use a comma-separated list.
- `p_from`: Email address from which the email is sent (required). This email address must be a valid address. Otherwise, the message is not sent. Please note: If an instance administrator has already defined a 'Default Email From…
- `p_body`: Body of the email in plain text, not HTML (required). If a value is passed to `p_body_html`, then this is the only text the recipient sees. If a value is not passed to `p_body_html`, then this text only displays for…
- `p_body_html`: Body of the email in HTML format. This must be a full HTML document including the <html> and <body> tags. A single line cannot exceed 1000 characters without a carriage return or line feed (CRLF).
- `p_subj`: Subject of the email.
- `p_cc`: Valid email addresses to which the email is copied. For multiple email addresses, use a comma-separated list.
- `p_bcc`: Valid email addresses to which the email is blind copied. For multiple email addresses, use a comma-separated list.
- `p_replyto`: Specify a valid email address to instruct recipient's email client to send human-generated replies to this address rather than the address specified in `p_from`.

**Returns:** This function returns a `NUMBER` representing the unique numeric identifier associated with the mail message. This unique identifier can be used in a call to `APEX_MAIL.ADD_ATTACHMENT` to attach files to the mail.

### `send (function)`

```plsql
function send (
    p_to        in varchar2,
    p_from      in varchar2,
    p_body      in clob,
    p_body_html in clob     default null,
    p_subj      in varchar2 default null,
    p_cc        in varchar2 default null,
    p_bcc       in varchar2 default null,
    p_replyto   in varchar2 default null )
    return number;
```

**Parameters**

- `p_to`: Valid email address to which the email is sent (required). For multiple email addresses, use a comma-separated list.
- `p_from`: Email address from which the email is sent (required). This email address must be a valid address. Otherwise, the message is not sent. Please note: If an instance administrator has already defined a 'Default Email From…
- `p_body`: Body of the email in plain text, not HTML (required). If a value is passed to `p_body_html`, then this is the only text the recipient sees. If a value is not passed to `p_body_html`, then this text only displays for…
- `p_body_html`: Body of the email in HTML format. This must be a full HTML document including the <html> and <body> tags. A single line cannot exceed 1000 characters without a carriage return or line feed (CRLF).
- `p_subj`: Subject of the email.
- `p_cc`: Valid email addresses to which the email is copied. For multiple email addresses, use a comma-separated list.
- `p_bcc`: Valid email addresses to which the email is blind copied. For multiple email addresses, use a comma-separated list.
- `p_replyto`: Specify a valid email address to instruct recipient's email client to send human-generated replies to this address rather than the address specified in `p_from`.

**Returns:** This function returns a `NUMBER` representing the unique numeric identifier associated with the mail message. This unique identifier can be used in a call to `APEX_MAIL.ADD_ATTACHMENT` to attach files to the mail.

### `send (function)`

```plsql
function send (
    p_template_static_id in varchar2,
    p_placeholders       in clob,
    p_to                 in varchar2,
    p_cc                 in varchar2 default null,
    p_bcc                in varchar2 default null,
    p_from               in varchar2 default null,
    p_replyto            in varchar2 default null,
    p_application_id     in number   default wwv_flow_security.g_flow_id,
    p_language_override  in varchar2 default null )
    return number;
```

**Parameters**

- `p_template_static_id`: Static identifier string, used to identify the shared component email template.
- `p_placeholders`: JSON string representing the placeholder names along with the values, to be substituted.
- `p_to`: (Required) Valid email address to which the email is sent. For multiple email addresses, use a comma-separated list.
- `p_cc`: Valid email addresses to which the email is copied. For multiple email addresses, use a comma-separated list.
- `p_bcc`: Valid email addresses to which the email is blind copied. For multiple email addresses, use a comma-separated list.
- `p_from`: This must be a valid email address from which the email is sent. If `p_from` is not provided: the 'Application Email From Address' will be used (if provided under 'Application Definition') else, `p_replyto` will be…
- `p_replyto`: Specify a valid email address to instruct recipient's email client to send human-generated replies to this address rather than the address specified in `p_from`.
- `p_application_id`: Application ID where the email template is defined. Defaults to the current application (if called from within an application).
- `p_language_override`: language of a translated template to use. Use a language code like "en", "fr" or "de-at" here. An application translation for this language must exist, otherwise the argument is being ignored.

**Returns:** This function returns a `NUMBER` representing the unique numeric identifier associated with the mail message. This unique identifier can be used in a call to `APEX_MAIL.ADD_ATTACHMENT` to attach files to the mail.
