# plugin-variants/sendEMail

- componentType: `process`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### emailHeader

- `from` — `<STRING>`; Enter the email address to display as the sender of the email. This email address must be a valid address. Otherwise, the message will not be sent. Use substitution syntax if you want to use a dynamic value.; Yes; `&APP_EMAIL.`; —; maxLength=4000; —;
- `to` — `<STRING>`; Enter the email recipients by specifying one or more email addresses. For multiple email addresses, use a comma-separated list. Use substitution syntax if you want to use a dynamic value.; Yes; —; —; maxLength=4000; —;
- `cc` — `<STRING>`; Enter the carbon copy email recipients by specifying one or more email addresses. For multiple email addresses, use a comma-separated list. Use substitution syntax if you want to use a dynamic value.; No; —; —; maxLength=4000; —;
- `bcc` — `<STRING>`; Enter the blind carbon copy email recipients by specifying one or more email addresses. For multiple email addresses, use a comma-separated list. Use substitution syntax if you want to use a dynamic value.; No; —; —; maxLength=4000; —;

### identification (direct group)

- `name` — `<STRING>`; Enter the name of the process for easy identification by developers.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[sendEMail:"Send E-Mail"]>`; —; —;
- `executionChain` — `<@process>`; —; No; —; —; lovType=COMPONENT; —;
- `editableRegion` — `<@region>`; —; No; —; —; lovType=COMPONENT, requiredWhen=process[identification.type] requires feature REGION_REQUIRED; `process[identification.type] = sendEMail`;

### emailContent

- `replyTo` — `<STRING>`; Enter the email address replies should be sent to. If not specified the e-mail address entered in From will be used. Use substitution syntax if you want to use a dynamic value.; No; —; —; maxLength=4000; —;
- `subject` — `<STRING>`; Enter the subject of the e-mail. Use substitution syntax, such as &amp\;P6_PRODUCT_NAME., if you want to include a dynamic value.; Yes; —; —; maxLength=4000; `process[emailTemplate.emailTemplate] is absent`;
- `bodyPlainText` — `<STRING>`; Enter the text of the e-mail. The plain text version is used if the recipient&#39\;s e-mail client does not support rich text display. Use substitution syntax, such as &amp\;P6_PRODUCT_NAME., if you want to include dynamic content in your text. Note: The SMTP/MIME specification dictates that no single line shall exceed 1000 characters. To comply with this restriction, you must add a carriage return or line feed characters to break your text into chunks of 1000 characters or less. Failing to do so will result in erroneous email messages, including partial messages or messages with extraneous exclamation points.; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `process[emailTemplate.emailTemplate] is absent`;
- `bodyHtml` — `<STRING>`; Enter text that yields a multi-part HTML message, including both plain text and HTML content. The settings and capabilities of the recipient&#39\;s email client will determine what displays. Although most modern email clients can read an HTML formatted email, remember that some users disable this functionality to address security issues. Use substitution syntax, such as &amp\;P6_PRODUCT_NAME., if you want to include dynamic content in the text. When referencing images using the &lt\;img /&gt\; tag, remember that the images must be accessible to the recipient&#39\;s email client in order for them to see the image. For example, suppose you reference an image on your network called hello.gif as follows:  &lt\;img src=&quot\;http://example.com/hello.gif&quot\; alt=&quot\;Hello&quot\; /&gt\;  In this example, the image is not attached to the email, but is referenced by the email. For the recipient to see it, they must be able to access the image using a Web browser. If the image is inside a firewall and the recipient is outside of the firewall, the image will not display. For this reason, avoid using images. If you must include images, be sure to include the ALT attribute to provide a textual description in the event the image is not accessible. Note: The SMTP/MIME specification dictates that no single line shall exceed 1000 characters. To comply with this restriction, you must add a carriage return or line feed characters to break your text into chunks of 1000 characters or less. Failing to do so will result in erroneous email messages, including partial messages or messages with extraneous exclamation points.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `process[emailTemplate.emailTemplate] is absent`;

### emailTemplate

- `emailTemplate` — `<@emailTemplate>`; Choose an email template to use.; No; —; —; lovType=COMPONENT; —;
- `escapeBodySubstitutions` — `<STRING>`; Whether to escape substitution values in the HTML body.; No; `true`; `<enum:[true:"Yes", false:"No"]>`; maxLength=4000, deprecatedValues=false; `process[emailTemplate.emailTemplate] is absent` and `process[emailContent.bodyHtml] is present`;
- `placeholderValues` — `<STRING>`; Template placeholder names along with the values, to be substituted.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `process[emailTemplate.emailTemplate] is present`;
- `languageOverride` — `<STRING>`; If a language code is specified, the process will look up the template from an application translation for this language. If no translation exists, the process uses the primary language of the application. Substitution syntax is supported. Language code hierarchy is supported. If a value of "fr-ca" (French - Canada) is specified, but only a translation for "fr" (french) exists, this translation is being used.; No; —; —; maxLength=128; `process[emailTemplate.emailTemplate] is present`;

### genAI

- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `process[identification.type] satisfies: Configurable "AI Enabled"` and `process[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `process[identification.type] satisfies: Configurable "AI Enabled"` and `process[genAI.enabled] = true` and `process[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `process[identification.type] satisfies: Configurable "AI System Prompt"` and `process[identification.type] satisfies: Configurable "AI Enabled"` and `process[genAI.enabled] = true` and `process[genAI.agent] is absent` or `?`;

### emailAttachments

- `attachmentSql` — `<STRING>`; Enter a SQL statement which returns one or more BLOBs that are attached as files to the e-mail. If the content_id column contains a null value then the associated files will be regular attachments. Files such as documents or zip archives are generally attached in this way. If the value of the content_id is non-null then the associated file will be marked as being attached inline. The value of the content_id column will be used as the CID (Content ID) of the attachment. This CID value can be used in the HTML code of the email in order to embed images directly within the email content. Note that some email clients may not automatically display inline attachments. Also note that email standards dictate various requirements for the format of content identifiers. Oracle APEX does not enforce compliance with these standards.; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; —;

### emailDispatchMode

- `sendImmediately` — `<BOOLEAN>`; Specify whether this email is sent immediately. This will also send all emails currently in the &PRODUCT_NAME. email queue table. By default, &PRODUCT_NAME. stores unsent email messages in a table and periodically delivers them for better system performance.; Yes; `false`; —; —; —;

### execution

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `point` — `<STRING>`; —; Yes; `processing`; `<enum:[newSession:"New Session", beforeHeader:"Before Header", afterHeader:"After Header", beforeRegions:"Before Regions", afterRegions:"After Regions", beforeFooter:"Before Footer", afterFooter:"After Footer", afterSubmit:"After Submit", processing:"Processing", ajaxCallback:"Ajax Callback"]>`; —; `process[identification.executionChain] is absent`;
- `runProcess` — `<STRING>`; —; Yes; `oncePerPageVisitDefault`; `<enum:[oncePerSessionOrWhenReset:"Once Per Session or When Reset", oncePerPageVisitDefault:"Once Per Page Visit (default)"]>`; —; `process[identification.executionChain] is absent`;

### successMessage

- `successMessage` — `<STRING>`; Enter the success message for this process. If the process runs and does not generate an error, then this process success message displays in the notification section of the resulting page displayed. If you are branching to another page via a URL redirect, you may need to check the preserve success message attribute. For multi row processes, the following substitution string can be used to get the number of records processed:    Insert: #MRI_COUNT#   Update: #MRU_COUNT#   Delete: #MRD_COUNT#  For the Send E-Mail process type the substitution string #TO# can be used to get the addressees of the e-mail. Plug-ins can have other substitution strings as well. See Plug-in documentation for details.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### error

- `errorMessage` — `<STRING>`; Enter the error message for this process. This message displays if an unhandled exception is raised. After any error processing stops, a rollback is issued and an error message displays. Note: the SQL error message sqlerrm displays by default if On Error Page is defined as the error display location, there is no need to add #SQLERRM# to your error text. Error messages can include the following substitution strings:    #SQLERRM_TEXT#   Text of error message without the error number.   #SQLERRM#   Complete error message. ; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `displayLocation` — `<STRING>`; —; Yes; `inlineInNotification`; `<enum:[inlineInNotification:"Inline in Notification", onErrorPage:"On Error Page"]>`; —; `process[identification.executionChain] is absent` and (`process[execution.point] = afterSubmit [explicit]` or `process[execution.point] = processing [explicit]`);

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `executionMappingIdentifier` — `<STRING>`; —; No; —; —; numeric value, for import, use distinct values across page processes in the application, compiler: unique among process components within the same page, two omitted values collide; —;

### serverSideCondition

- `whenButtonPressed` — `<@button>`; —; No; —; —; lovType=COMPONENT; —;
- `executionScope` — `<STRING>`; —; Yes; `forCreatedAndModifiedRows`; `<enum:[forCreatedAndModifiedRows:"For Created and Modified Rows", allSubmittedRows:"All Submitted Rows"]>`; —; `process[identification.type] = sendEMail` and `process[identification.editableRegion] is present`;
- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `process[serverSideCondition.type] = rowsReturned` or `process[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `process[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `process[serverSideCondition.type] = expression` and `process[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `process[serverSideCondition.type] = expression` and `process[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `process[serverSideCondition.type] = expression` and `process[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `process[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `process[serverSideCondition.type] = functionBody` and `process[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `process[serverSideCondition.type] = functionBody` and `process[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `process[serverSideCondition.type] = request=Value` or `process[serverSideCondition.type] = request!=Value` or `process[serverSideCondition.type] = requestIsContainedInValue` or `process[serverSideCondition.type] = requestIsNotContainedInValue` or `process[serverSideCondition.type] = currentLanguageIsContainedInValue` or `process[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `process[serverSideCondition.type] = currentLanguage!=value` or `process[serverSideCondition.type] = currentLanguage=value` or `process[serverSideCondition.type] = cgiEnvDadName=value` or `process[serverSideCondition.type] = cgiEnvDadName!=value` or `process[serverSideCondition.type] = cgiEnvServerName=value` or `process[serverSideCondition.type] = cgiEnvServerName!=value` or `process[serverSideCondition.type] = cgiEnvHttpHost=value` or `process[serverSideCondition.type] = cgiEnvHttpHost!=value` or `process[serverSideCondition.type] = item=value` or `process[serverSideCondition.type] = item!=value` or `process[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `process[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `process[serverSideCondition.type] = textIsContainedInValue` or `process[serverSideCondition.type] = textIsNotContainedInValue` or `process[serverSideCondition.type] = text=value` or `process[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `process[serverSideCondition.type] = item=value` or `process[serverSideCondition.type] = item!=value` or `process[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `process[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `process[serverSideCondition.type] = itemIsNull` or `process[serverSideCondition.type] = itemIsNotNull` or `process[serverSideCondition.type] = itemIsZero` or `process[serverSideCondition.type] = itemIsNotZero` or `process[serverSideCondition.type] = itemIsNullOrZero` or `process[serverSideCondition.type] = itemIsNotNullAndNotZero` or `process[serverSideCondition.type] = itemContainsNoSpaces` or `process[serverSideCondition.type] = itemIsNumeric` or `process[serverSideCondition.type] = itemIsNotNumeric` or `process[serverSideCondition.type] = itemIsAlphanumeric` or `process[serverSideCondition.type] = itemIsInColonDelimitedList` or `process[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `process[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `process[serverSideCondition.type] = userPreference=value` or `process[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `process[serverSideCondition.type] = currentPage=page` or `process[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `process[serverSideCondition.type] = currentPageInList` or `process[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `process[serverSideCondition.type] = textIsContainedInItem` or `process[serverSideCondition.type] = textIsContainedInValue` or `process[serverSideCondition.type] = textIsNotContainedInValue` or `process[serverSideCondition.type] = text=value` or `process[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `process[serverSideCondition.type] = itemIsInColonDelimitedList` or `process[serverSideCondition.type] = itemIsNotInColonDelimitedList`;
- `executeCondition` — `<STRING>`; —; Yes; `forEachRow`; `<enum:[forEachRow:"For Each Row", once:"Once"]>`; —; `process[identification.type] = sendEMail` and `process[identification.editableRegion] is present` and `process[serverSideCondition.type] is present` and `process[serverSideCondition.type] != never`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### identification (direct group)

- `formRegion` — `<@region>`; —; Yes; —; —; lovType=COMPONENT; `process[identification.type] satisfies: Form`;

### genAI

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `process[identification.type] satisfies: Configurable "AI Enabled"`;

### source

- `location` — `<STRING>`; —; Yes; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL"]>`; —; ?;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `process[source.location] = localDatabase [explicit]`;
- `plsqlCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `process[source.location] = localDatabase [explicit]` and `process[source.language] = plsql [explicit]`;
- `javaScriptCode` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `process[source.location] = localDatabase [explicit]` and `process[source.language] = javaScript-mle [explicit]`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `process[source.location] = restEnabledSql [explicit]`;
- `plsqlCode` — `<STRING>`; Enter the PL/SQL code to be executed on the remote database.; Yes; —; —; multiline, fenceLanguage=plsql; `process[source.location] = restEnabledSql [explicit]`;
