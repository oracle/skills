# plugin-variants/sendEMail

- componentType: `action`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### emailHeader

- `from` — `<STRING>`; Enter the email address to display as the sender of the email. This email address must be a valid address. Otherwise, the message will not be sent. Use substitution syntax if you want to use a dynamic value.; Yes; `&APP_EMAIL.`; —; maxLength=4000; —;
- `to` — `<STRING>`; Enter the email recipients by specifying one or more email addresses. For multiple email addresses, use a comma-separated list. Use substitution syntax if you want to use a dynamic value.; Yes; —; —; maxLength=4000; —;
- `cc` — `<STRING>`; Enter the carbon copy email recipients by specifying one or more email addresses. For multiple email addresses, use a comma-separated list. Use substitution syntax if you want to use a dynamic value.; No; —; —; maxLength=4000; —;
- `bcc` — `<STRING>`; Enter the blind carbon copy email recipients by specifying one or more email addresses. For multiple email addresses, use a comma-separated list. Use substitution syntax if you want to use a dynamic value.; No; —; —; maxLength=4000; —;

### identification (direct group)

- `name` — `<STRING>`; Enter a name for the task definition action.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[sendEMail:"Send E-Mail"]>`; —; —;

### emailContent

- `replyTo` — `<STRING>`; Enter the email address replies should be sent to. If not specified the e-mail address entered in From will be used. Use substitution syntax if you want to use a dynamic value.; No; —; —; maxLength=4000; —;
- `subject` — `<STRING>`; Enter the subject of the e-mail. Use substitution syntax, such as &amp\;P6_PRODUCT_NAME., if you want to include a dynamic value.; Yes; —; —; maxLength=4000; `action[emailTemplate.emailTemplate] is absent`;
- `bodyPlainText` — `<STRING>`; Enter the text of the e-mail. The plain text version is used if the recipient&#39\;s e-mail client does not support rich text display. Use substitution syntax, such as &amp\;P6_PRODUCT_NAME., if you want to include dynamic content in your text. Note: The SMTP/MIME specification dictates that no single line shall exceed 1000 characters. To comply with this restriction, you must add a carriage return or line feed characters to break your text into chunks of 1000 characters or less. Failing to do so will result in erroneous email messages, including partial messages or messages with extraneous exclamation points.; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `action[emailTemplate.emailTemplate] is absent`;
- `bodyHtml` — `<STRING>`; Enter text that yields a multi-part HTML message, including both plain text and HTML content. The settings and capabilities of the recipient&#39\;s email client will determine what displays. Although most modern email clients can read an HTML formatted email, remember that some users disable this functionality to address security issues. Use substitution syntax, such as &amp\;P6_PRODUCT_NAME., if you want to include dynamic content in the text. When referencing images using the &lt\;img /&gt\; tag, remember that the images must be accessible to the recipient&#39\;s email client in order for them to see the image. For example, suppose you reference an image on your network called hello.gif as follows:  &lt\;img src=&quot\;http://example.com/hello.gif&quot\; alt=&quot\;Hello&quot\; /&gt\;  In this example, the image is not attached to the email, but is referenced by the email. For the recipient to see it, they must be able to access the image using a Web browser. If the image is inside a firewall and the recipient is outside of the firewall, the image will not display. For this reason, avoid using images. If you must include images, be sure to include the ALT attribute to provide a textual description in the event the image is not accessible. Note: The SMTP/MIME specification dictates that no single line shall exceed 1000 characters. To comply with this restriction, you must add a carriage return or line feed characters to break your text into chunks of 1000 characters or less. Failing to do so will result in erroneous email messages, including partial messages or messages with extraneous exclamation points.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `action[emailTemplate.emailTemplate] is absent`;

### emailTemplate

- `emailTemplate` — `<@emailTemplate>`; Choose an email template to use.; No; —; —; lovType=COMPONENT; —;
- `escapeBodySubstitutions` — `<STRING>`; Whether to escape substitution values in the HTML body.; No; `true`; `<enum:[true:"Yes", false:"No"]>`; maxLength=4000, deprecatedValues=false; `action[emailTemplate.emailTemplate] is absent` and `action[emailContent.bodyHtml] is present`;
- `placeholderValues` — `<STRING>`; Template placeholder names along with the values, to be substituted.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `action[emailTemplate.emailTemplate] is present`;
- `languageOverride` — `<STRING>`; If a language code is specified, the process will look up the template from an application translation for this language. If no translation exists, the process uses the primary language of the application. Substitution syntax is supported. Language code hierarchy is supported. If a value of "fr-ca" (French - Canada) is specified, but only a translation for "fr" (french) exists, this translation is being used.; No; —; —; maxLength=128; `action[emailTemplate.emailTemplate] is present`;

### emailAttachments

- `attachmentSql` — `<STRING>`; Enter a SQL statement which returns one or more BLOBs that are attached as files to the e-mail. If the content_id column contains a null value then the associated files will be regular attachments. Files such as documents or zip archives are generally attached in this way. If the value of the content_id is non-null then the associated file will be marked as being attached inline. The value of the content_id column will be used as the CID (Content ID) of the attachment. This CID value can be used in the HTML code of the email in order to embed images directly within the email content. Note that some email clients may not automatically display inline attachments. Also note that email standards dictate various requirements for the format of content identifiers. Oracle APEX does not enforce compliance with these standards.; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; —;

### emailDispatchMode

- `sendImmediately` — `<BOOLEAN>`; Specify whether this email is sent immediately. This will also send all emails currently in the &PRODUCT_NAME. email queue table. By default, &PRODUCT_NAME. stores unsent email messages in a table and periodically delivers them for better system performance.; Yes; `false`; —; —; —;

### execution

- `onEvent` — `<STRING>`; —; Yes; `claim`; `<enum:[claim:"Claim", complete:"Complete", setOutcome:"Set Outcome", delegate:"Delegate", updateComment:"Update Comment", updatePriority:"Update Priority", updateParameter:"Update Parameter", release:"Release", cancel:"Cancel", create:"Create", requestInformation:"Request Information", submitInformation:"Submit Information", beforeExpire:"Before Expire", expire:"Expire", fail:"Fail"]>`; —; —;
- `outcome` — `<STRING>`; —; No; —; `<enum:[approved:"Approved", rejected:"Rejected"]>`; —; `action[execution.onEvent] = complete [explicit]` and `taskDefinition[identification.type] = approval`;
- `outcome` — `<STRING>`; —; Yes; —; —; maxLength=255; `action[execution.onEvent] = setOutcome [explicit]`;
- `beforeExpirationInterval` — `<STRING>`; —; No; —; —; —; `action[execution.onEvent] = beforeExpire [explicit]`;
- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;

### successMessage

- `successMessage` — `<STRING>`; Enter the success message for this process. If the process runs and does not generate an error, then this process success message displays in the notification section of the resulting page displayed. If you are branching to another page via a URL redirect, you may need to check the preserve success message attribute. For multi row processes, the following substitution string can be used to get the number of records processed:    Insert: #MRI_COUNT#   Update: #MRU_COUNT#   Delete: #MRD_COUNT#  For the Send E-Mail process type the substitution string #TO# can be used to get the addressees of the e-mail. Plug-ins can have other substitution strings as well. See Plug-in documentation for details.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### error

- `errorMessage` — `<STRING>`; Enter an error message to be written to the task history when the processing fails. Use #SQLERRM# as a placeholder for the actual ORA error message.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `logging` — `<STRING>`; —; Yes; `none`; `<enum:[none:"None", success:"Success", failure:"Failure", all:"All"]>`; —; —;
- `stopExecutionOnError` — `<BOOLEAN>`; Enable when processing for the current task should stop on error. Subsequent actions will not be processed in this case and the task will go the ERRORED state.; Yes; `true`; —; —; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[rowsReturned:"Rows returned", noRowsReturned:"No Rows returned", expression:"Expression", functionBody:"Function Body", item=value:"Item = Value", item!=value:"Item != Value", itemIsNull:"Item is NULL", itemIsNotNull:"Item is NOT NULL", itemIsZero:"Item is zero", itemIsNotZero:"Item is NOT zero", itemIsNullOrZero:"Item is NULL or zero", itemIsNotNullAndNotZero:"Item is NOT NULL and NOT zero", itemContainsNoSpaces:"Item contains no spaces", itemIsNumeric:"Item is numeric", itemIsNotNumeric:"Item is NOT numeric", itemIsAlphanumeric:"Item is alphanumeric", itemIsInColonDelimitedList:"Item is in colon delimited list", itemIsNotInColonDelimitedList:"Item is NOT in colon delimited list", textIsContainedInItem:"Text is contained in Item", text=value:"Text = Value", text!=value:"Text != Value", textIsContainedInValue:"Text is contained in Value", textIsNotContainedInValue:"Text is NOT contained in Value", never:"Never"]>`; deprecatedValues=textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `action[serverSideCondition.type] = rowsReturned` or `action[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `action[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `action[serverSideCondition.type] = expression` and `action[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `action[serverSideCondition.type] = expression` and `action[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `action[serverSideCondition.type] = expression` and `action[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `action[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `action[serverSideCondition.type] = functionBody` and `action[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `action[serverSideCondition.type] = functionBody` and `action[serverSideCondition.language] = javaScript-mle [explicit]`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `action[serverSideCondition.type] = item=value` or `action[serverSideCondition.type] = item!=value` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `action[serverSideCondition.type] = itemIsNull` or `action[serverSideCondition.type] = itemIsNotNull` or `action[serverSideCondition.type] = itemIsZero` or `action[serverSideCondition.type] = itemIsNotZero` or `action[serverSideCondition.type] = itemIsNullOrZero` or `action[serverSideCondition.type] = itemIsNotNullAndNotZero` or `action[serverSideCondition.type] = itemContainsNoSpaces` or `action[serverSideCondition.type] = itemIsNumeric` or `action[serverSideCondition.type] = itemIsNotNumeric` or `action[serverSideCondition.type] = itemIsAlphanumeric` or `action[serverSideCondition.type] = itemIsInColonDelimitedList` or `action[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `action[serverSideCondition.type] = textIsContainedInItem`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `action[serverSideCondition.type] = textIsContainedInItem` or `action[serverSideCondition.type] = textIsContainedInValue` or `action[serverSideCondition.type] = textIsNotContainedInValue` or `action[serverSideCondition.type] = text=value` or `action[serverSideCondition.type] = text!=value`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `action[serverSideCondition.type] = item=value` or `action[serverSideCondition.type] = item!=value` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `action[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `action[serverSideCondition.type] = textIsContainedInValue` or `action[serverSideCondition.type] = textIsNotContainedInValue` or `action[serverSideCondition.type] = text=value` or `action[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `action[serverSideCondition.type] = itemIsInColonDelimitedList` or `action[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; ?;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `action[source.location] = localDatabase [explicit]`;
- `plsqlCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `action[source.location] = localDatabase [explicit]` and `action[source.language] = plsql [explicit]`;
- `javaScriptCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `action[source.location] = localDatabase [explicit]` and `action[source.language] = javaScript-mle [explicit]`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `action[source.location] = restEnabledSql [explicit]`;
- `plsqlCode` — `<STRING>`; Enter the PL/SQL code to be executed on the remote database.; Yes; —; —; multiline, fenceLanguage=plsql; `action[source.location] = restEnabledSql [explicit]`;
