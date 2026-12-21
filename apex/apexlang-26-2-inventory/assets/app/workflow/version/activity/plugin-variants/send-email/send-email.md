# plugin-variants/sendEMail

- componentType: `activity`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### emailHeader

- `from` — `<STRING>`; Enter the email address to display as the sender of the email. This email address must be a valid address. Otherwise, the message will not be sent. Use substitution syntax if you want to use a dynamic value.; Yes; `&APP_EMAIL.`; —; maxLength=4000; —;
- `to` — `<STRING>`; Enter the email recipients by specifying one or more email addresses. For multiple email addresses, use a comma-separated list. Use substitution syntax if you want to use a dynamic value.; Yes; —; —; maxLength=4000; —;
- `cc` — `<STRING>`; Enter the carbon copy email recipients by specifying one or more email addresses. For multiple email addresses, use a comma-separated list. Use substitution syntax if you want to use a dynamic value.; No; —; —; maxLength=4000; —;
- `bcc` — `<STRING>`; Enter the blind carbon copy email recipients by specifying one or more email addresses. For multiple email addresses, use a comma-separated list. Use substitution syntax if you want to use a dynamic value.; No; —; —; maxLength=4000; —;

### identification (direct group)

- `name` — `<STRING>`; Enter a name for the workflow activity.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[sendEMail:"Send E-Mail"]>`; —; —;

### genAI

- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` and `activity[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `activity[identification.type] satisfies: Configurable "AI System Prompt"` and `activity[identification.type] satisfies: Configurable "AI Enabled"` and `activity[genAI.enabled] = true` and `activity[genAI.agent] is absent` or `?`;

### emailContent

- `replyTo` — `<STRING>`; Enter the email address replies should be sent to. If not specified the e-mail address entered in From will be used. Use substitution syntax if you want to use a dynamic value.; No; —; —; maxLength=4000; —;
- `subject` — `<STRING>`; Enter the subject of the e-mail. Use substitution syntax, such as &amp\;P6_PRODUCT_NAME., if you want to include a dynamic value.; Yes; —; —; maxLength=4000; `activity[emailTemplate.emailTemplate] is absent`;
- `bodyPlainText` — `<STRING>`; Enter the text of the e-mail. The plain text version is used if the recipient&#39\;s e-mail client does not support rich text display. Use substitution syntax, such as &amp\;P6_PRODUCT_NAME., if you want to include dynamic content in your text. Note: The SMTP/MIME specification dictates that no single line shall exceed 1000 characters. To comply with this restriction, you must add a carriage return or line feed characters to break your text into chunks of 1000 characters or less. Failing to do so will result in erroneous email messages, including partial messages or messages with extraneous exclamation points.; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `activity[emailTemplate.emailTemplate] is absent`;
- `bodyHtml` — `<STRING>`; Enter text that yields a multi-part HTML message, including both plain text and HTML content. The settings and capabilities of the recipient&#39\;s email client will determine what displays. Although most modern email clients can read an HTML formatted email, remember that some users disable this functionality to address security issues. Use substitution syntax, such as &amp\;P6_PRODUCT_NAME., if you want to include dynamic content in the text. When referencing images using the &lt\;img /&gt\; tag, remember that the images must be accessible to the recipient&#39\;s email client in order for them to see the image. For example, suppose you reference an image on your network called hello.gif as follows:  &lt\;img src=&quot\;http://example.com/hello.gif&quot\; alt=&quot\;Hello&quot\; /&gt\;  In this example, the image is not attached to the email, but is referenced by the email. For the recipient to see it, they must be able to access the image using a Web browser. If the image is inside a firewall and the recipient is outside of the firewall, the image will not display. For this reason, avoid using images. If you must include images, be sure to include the ALT attribute to provide a textual description in the event the image is not accessible. Note: The SMTP/MIME specification dictates that no single line shall exceed 1000 characters. To comply with this restriction, you must add a carriage return or line feed characters to break your text into chunks of 1000 characters or less. Failing to do so will result in erroneous email messages, including partial messages or messages with extraneous exclamation points.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `activity[emailTemplate.emailTemplate] is absent`;

### emailTemplate

- `emailTemplate` — `<@emailTemplate>`; Choose an email template to use.; No; —; —; lovType=COMPONENT; —;
- `escapeBodySubstitutions` — `<STRING>`; Whether to escape substitution values in the HTML body.; No; `true`; `<enum:[true:"Yes", false:"No"]>`; maxLength=4000, deprecatedValues=false; `activity[emailTemplate.emailTemplate] is absent` and `activity[emailContent.bodyHtml] is present`;
- `placeholderValues` — `<STRING>`; Template placeholder names along with the values, to be substituted.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `activity[emailTemplate.emailTemplate] is present`;
- `languageOverride` — `<STRING>`; If a language code is specified, the process will look up the template from an application translation for this language. If no translation exists, the process uses the primary language of the application. Substitution syntax is supported. Language code hierarchy is supported. If a value of "fr-ca" (French - Canada) is specified, but only a translation for "fr" (french) exists, this translation is being used.; No; —; —; maxLength=128; `activity[emailTemplate.emailTemplate] is present`;

### emailAttachments

- `attachmentSql` — `<STRING>`; Enter a SQL statement which returns one or more BLOBs that are attached as files to the e-mail. If the content_id column contains a null value then the associated files will be regular attachments. Files such as documents or zip archives are generally attached in this way. If the value of the content_id is non-null then the associated file will be marked as being attached inline. The value of the content_id column will be used as the CID (Content ID) of the attachment. This CID value can be used in the HTML code of the email in order to embed images directly within the email content. Note that some email clients may not automatically display inline attachments. Also note that email standards dictate various requirements for the format of content identifiers. Oracle APEX does not enforce compliance with these standards.; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; —;

### emailDispatchMode

- `sendImmediately` — `<BOOLEAN>`; Specify whether this email is sent immediately. This will also send all emails currently in the &PRODUCT_NAME. email queue table. By default, &PRODUCT_NAME. stores unsent email messages in a table and periodically delivers them for better system performance.; Yes; `false`; —; —; —;

### additionalData

- `sqlQuery` — `<STRING>`; Enter a SQL query to read additional data.                 The column names of the query can be used as bind variables and substitution                 strings to evaluate conditions or activity variables during the execution of the activity.                 The result of the query should contain only one row.                  If the query returns no result or more than one row then the activity fails during execution.; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; ?;

### deadline

- `dueOnType` — `<STRING>`; —; No; —; `<enum:[interval:"Interval", sqlQuery:"SQL Query", expression:"Expression", functionBody:"Function Body", schedulerExpression:"Scheduler Expression"]>`; —; ?;
- `interval` — `<STRING>`; —; Yes; —; —; maxLength=255; `activity[deadline.dueOnType] = interval`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activity[deadline.dueOnType] = sqlQuery`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activity[deadline.dueOnType] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `activity[deadline.dueOnType] = expression` and `activity[deadline.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[deadline.dueOnType] = expression` and `activity[deadline.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activity[deadline.dueOnType] = expression` and `activity[deadline.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activity[deadline.dueOnType] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `activity[deadline.dueOnType] = functionBody` and `activity[deadline.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `activity[deadline.dueOnType] = functionBody` and `activity[deadline.language] = javaScript-mle [explicit]`;
- `schedulerExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=255; `activity[deadline.dueOnType] = schedulerExpression`;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### parallelFlow

- `branch` — `<@branch>`; —; No; —; —; lovType=COMPONENT; ?;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `label` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `diagram` — `<STRING>`; —; No; —; —; —; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### genAI

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `activity[identification.type] satisfies: Configurable "AI Enabled"`;

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; ?;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `activity[source.location] = localDatabase [explicit]`;
- `plsqlCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `activity[source.location] = localDatabase [explicit]` and `activity[source.language] = plsql [explicit]`;
- `javaScriptCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `activity[source.location] = localDatabase [explicit]` and `activity[source.language] = javaScript-mle [explicit]`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `activity[source.location] = restEnabledSql [explicit]`;
- `plsqlCode` — `<STRING>`; Enter the PL/SQL code to be executed on the remote database.; Yes; —; —; multiline, fenceLanguage=plsql; `activity[source.location] = restEnabledSql [explicit]`;
