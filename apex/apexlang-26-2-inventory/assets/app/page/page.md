# page

- componentType: `page`
- identifierRequired: true
- identifierProperty: `page`
- filePath: `pages/<filename>.apx`

## Properties

### identification (direct group)

- `page` — `<NUMBER>`; —; Yes; —; —; declarationIdentifier; —;
- `name` — `<STRING>`; Enter the name of the current page. This name is used in numerous Oracle APEX pages and reports, along with the page number and title.; Yes; —; —; maxLength=255; —;
- `alias` — `<STRING>`; —; No; —; —; maxLength=80, textCase=UPPER; `app[userInterface.globalPage] != current page ID`;
- `title` — `<STRING>`; Enter a title that will be displayed in the title bar of the browser window, and announced to screen reader users when they first open the page.         The Oracle APEX engine uses the title you specify here in place of the #TITLE# substitution string used in the page template. This title is inserted between the         HTML tags &lt\;TITLE&gt\; and &lt\;/TITLE&gt\;.         A good page title should provide a clear and concise description of the purpose of the page, can include the application name and sub-section of the application for additional         context, and should always include the most important, and unique information first. For example, if you have a 'Products' page in an 'Administration' section of a 'Customer Portal'         application, the page title could be defined as 'Products | Admin | Customer Portal'.; No; —; —; maxLength=255; `app[userInterface.globalPage] != current page ID`;
- `pageGroup` — `<@pageGroup>`; —; No; —; —; lovType=COMPONENT; `app[identification.type] = standard [explicit]` or `app[identification.type] = boilerplate [explicit]`;

### appearance

- `pageMode` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", modalDialog:"Modal Dialog", nonModalDialog:"Non-Modal Dialog"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `pageTemplate` — `<@pageTemplate>`; —; Yes; —; `<enum:[@/blank, @/left-and-right-side-columns, @/left-side-column, @/login, @/marquee, @/minimal-no-navigation, @/right-side-column, @/standard]>`; —; `app[userInterface.globalPage] != current page ID` and `page[appearance.pageMode] = normal [explicit]`;
- `dialogTemplate` — `<@pageTemplate>`; —; Yes; —; `<enum:[@/drawer, @/modal-dialog, @/wizard-modal-dialog]>`; —; `app[userInterface.globalPage] != current page ID` and (`page[appearance.pageMode] = modalDialog [explicit]` or `page[appearance.pageMode] = nonModalDialog [explicit]`);
- `templateOptions` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;
- `cssClasses` — `<STRING>`; Enter classes to add to this component. You may add multiple classes by separating them with spaces.; No; —; —; acceptsArray, maxLength=255; `app[userInterface.globalPage] != current page ID`;
- `mediaType` — `<STRING>`; —; No; —; —; maxLength=255; `app[userInterface.globalPage] != current page ID`;

### dialog

- `width` — `<STRING>`; —; No; —; —; maxLength=20; `app[userInterface.globalPage] != current page ID` and (`page[appearance.pageMode] = modalDialog [explicit]` or `page[appearance.pageMode] = nonModalDialog [explicit]`);
- `height` — `<STRING>`; —; No; —; —; maxLength=20; `app[userInterface.globalPage] != current page ID` and (`page[appearance.pageMode] = modalDialog [explicit]` or `page[appearance.pageMode] = nonModalDialog [explicit]`);
- `maxWidth` — `<STRING>`; —; No; —; —; maxLength=20; `app[userInterface.globalPage] != current page ID` and (`page[appearance.pageMode] = modalDialog [explicit]` or `page[appearance.pageMode] = nonModalDialog [explicit]`);
- `attributes` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `app[userInterface.globalPage] != current page ID` and (`page[appearance.pageMode] = modalDialog [explicit]` or `page[appearance.pageMode] = nonModalDialog [explicit]`);
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `app[userInterface.globalPage] != current page ID` and (`page[appearance.pageMode] = modalDialog [explicit]` or `page[appearance.pageMode] = nonModalDialog [explicit]`);
- `chained` — `<BOOLEAN>`; —; Yes; `true`; —; —; `app[userInterface.globalPage] != current page ID` and (`page[appearance.pageMode] = modalDialog [explicit]` or `page[appearance.pageMode] = nonModalDialog [explicit]`);
- `resizable` — `<BOOLEAN>`; —; Yes; `true`; —; —; `app[userInterface.globalPage] != current page ID` and (`page[appearance.pageMode] = modalDialog [explicit]` or `page[appearance.pageMode] = nonModalDialog [explicit]`);

### navigationMenu

- `overrideUserInterfaceLevel` — `<BOOLEAN>`; —; Yes; `false`; —; —; `app[userInterface.globalPage] != current page ID`;
- `list` — `<@list>`; —; No; —; —; lovType=COMPONENT; `app[userInterface.globalPage] != current page ID` and `page[navigationMenu.overrideUserInterfaceLevel] = true [explicit]`;
- `listPosition` — `<STRING>`; —; Yes; —; `<enum:[top:"Top", side:"Side"]>`; —; `app[userInterface.globalPage] != current page ID` and `page[navigationMenu.overrideUserInterfaceLevel] = true [explicit]` and `page[navigationMenu.list] is present`;
- `listTemplate` — `<@listTemplate>`; —; Yes; —; `<enum:[@/badge-list, @/cards, @/links-list, @/media-list, @/menu-bar, @/menu-popup, @/navigation-bar, @/side-navigation-menu, @/tabs, @/top-navigation-mega-menu, @/top-navigation-menu, @/top-navigation-tabs, @/wizard-progress]>`; —; `app[userInterface.globalPage] != current page ID` and `page[navigationMenu.overrideUserInterfaceLevel] = true [explicit]` and `page[navigationMenu.list] is present`;
- `templateOptions` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; `app[userInterface.globalPage] != current page ID` and `page[navigationMenu.overrideUserInterfaceLevel] = true [explicit]` and `page[navigationMenu.list] is present`;

### navigation

- `cursorFocus` — `<STRING>`; —; Yes; `doNotFocusCursor`; `<enum:[firstItemOnPage:"First item on page", doNotFocusCursor:"Do not focus cursor"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `warnOnUnsavedChanges` — `<BOOLEAN>`; —; Yes; `true`; —; —; `app[userInterface.globalPage] != current page ID`;

### javaScript

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; `app[userInterface.globalPage] != current page ID`;
- `functionAndGlobalVariableDeclaration` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[userInterface.globalPage] != current page ID`;
- `executeWhenPageLoads` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[userInterface.globalPage] != current page ID`;
- `includeStandardJavaScriptAndCss` — `<BOOLEAN>`; —; Yes; `true`; —; —; `app[userInterface.globalPage] != current page ID`;

### css

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; `app[userInterface.globalPage] != current page ID`;
- `inline` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=css; `app[userInterface.globalPage] != current page ID`;

### htmlHeader

- `htmlHeader` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `app[userInterface.globalPage] != current page ID`;
- `pageHtmlBodyAttribute` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `app[userInterface.globalPage] != current page ID`;

### headerAndFooter

- `headerText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `app[userInterface.globalPage] != current page ID`;
- `bodyHeader` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `app[userInterface.globalPage] != current page ID`;
- `footerText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `app[userInterface.globalPage] != current page ID`;

### readOnly

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; `app[userInterface.globalPage] != current page ID`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `app[userInterface.globalPage] != current page ID` and (`page[readOnly.type] = rowsReturned` or `page[readOnly.type] = noRowsReturned`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `app[userInterface.globalPage] != current page ID` and `page[readOnly.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[readOnly.type] = expression` and `page[readOnly.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[readOnly.type] = expression` and `page[readOnly.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[readOnly.type] = expression` and `page[readOnly.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `app[userInterface.globalPage] != current page ID` and `page[readOnly.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[readOnly.type] = functionBody` and `page[readOnly.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[readOnly.type] = functionBody` and `page[readOnly.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `app[userInterface.globalPage] != current page ID` and (`page[readOnly.type] = request=Value` or `page[readOnly.type] = request!=Value` or `page[readOnly.type] = requestIsContainedInValue` or `page[readOnly.type] = requestIsNotContainedInValue` or `page[readOnly.type] = currentLanguageIsContainedInValue` or `page[readOnly.type] = currentLanguageIsNotContainedInValue` or `page[readOnly.type] = currentLanguage!=value` or `page[readOnly.type] = currentLanguage=value` or `page[readOnly.type] = cgiEnvDadName=value` or `page[readOnly.type] = cgiEnvDadName!=value` or `page[readOnly.type] = cgiEnvServerName=value` or `page[readOnly.type] = cgiEnvServerName!=value` or `page[readOnly.type] = cgiEnvHttpHost=value` or `page[readOnly.type] = cgiEnvHttpHost!=value` or `page[readOnly.type] = item=value` or `page[readOnly.type] = item!=value` or `page[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `page[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `page[readOnly.type] = userPreference=value` or `page[readOnly.type] = userPreference!=value` or `page[readOnly.type] = textIsContainedInValue` or `page[readOnly.type] = textIsNotContainedInValue` or `page[readOnly.type] = text=value` or `page[readOnly.type] = text!=value`);
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `app[userInterface.globalPage] != current page ID` and (`page[readOnly.type] = item=value` or `page[readOnly.type] = item!=value` or `page[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `page[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `page[readOnly.type] = itemIsNull` or `page[readOnly.type] = itemIsNotNull` or `page[readOnly.type] = itemIsZero` or `page[readOnly.type] = itemIsNotZero` or `page[readOnly.type] = itemIsNullOrZero` or `page[readOnly.type] = itemIsNotNullAndNotZero` or `page[readOnly.type] = itemContainsNoSpaces` or `page[readOnly.type] = itemIsNumeric` or `page[readOnly.type] = itemIsNotNumeric` or `page[readOnly.type] = itemIsAlphanumeric` or `page[readOnly.type] = itemIsInColonDelimitedList` or `page[readOnly.type] = itemIsNotInColonDelimitedList` or `page[readOnly.type] = textIsContainedInItem`);
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `app[userInterface.globalPage] != current page ID` and (`page[readOnly.type] = userPreference=value` or `page[readOnly.type] = userPreference!=value`);
- `page` — `<INTEGER>`; —; Yes; —; —; —; `app[userInterface.globalPage] != current page ID` and (`page[readOnly.type] = currentPage=page` or `page[readOnly.type] = currentPage!=page`);
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `app[userInterface.globalPage] != current page ID` and (`page[readOnly.type] = currentPageInList` or `page[readOnly.type] = currentPageNotInList`);
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `app[userInterface.globalPage] != current page ID` and (`page[readOnly.type] = textIsContainedInItem` or `page[readOnly.type] = textIsContainedInValue` or `page[readOnly.type] = textIsNotContainedInValue` or `page[readOnly.type] = text=value` or `page[readOnly.type] = text!=value`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `app[userInterface.globalPage] != current page ID` and (`page[readOnly.type] = itemIsInColonDelimitedList` or `page[readOnly.type] = itemIsNotInColonDelimitedList`);

### security

- `authorizationScheme` — `<@authorization>`; Select an authorization scheme applied to the page. Authorization schemes are defined at the application-level and can be applied to many elements within the application. An authorization scheme is evaluated either once for each application session (at session creation), or once for each page view. If the selected authorization scheme evaluates to TRUE, then the page displays and is subject to other defined conditions. If it evaluates to FALSE, then the page does not display and an error message displays.; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `authentication` — `<STRING>`; —; Yes; `required`; `<enum:[required:"Page Requires Authentication", public:"Page Is Public"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `deepLinking` — `<STRING>`; —; No; —; `<enum:[true:"Enabled", false:"Disabled"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `pageAccessProtection` — `<STRING>`; —; Yes; `argumentsMustHaveChecksum`; `<enum:[unrestricted:"Unrestricted", argumentsMustHaveChecksum:"Arguments Must Have Checksum", noArgumentsSupported:"No Arguments Supported", noUrlAccess:"No URL Access"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `formAutoComplete` — `<STRING>`; —; Yes; `false`; `<enum:[true:"On", false:"Off"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `browserCache` — `<STRING>`; —; No; —; `<enum:[true:"Enabled", false:"Disabled"]>`; —; `app[userInterface.globalPage] != current page ID`;

### sessionManagement

- `rejoinSessions` — `<STRING>`; —; No; —; `<enum:[false:"Disabled", publicSessions:"Enabled for Public Sessions", allSessions:"Enabled for All Sessions"]>`; —; `app[userInterface.globalPage] != current page ID`;

### advanced

- `enableMetaTags` — `<BOOLEAN>`; —; Yes; `false`; —; —; `app[userInterface.globalPage] != current page ID` and `page[security.authentication] = public [explicit]`;
- `enableDuplicatePageSubmissions` — `<STRING>`; —; Yes; `true`; `<enum:[false:"No - Prevent page from being re-posted", true:"Yes - Enable page to be re-posted"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `reloadOnSubmit` — `<STRING>`; —; Yes; `onlyForSuccess`; `<enum:[always:"Always", onlyForSuccess:"Only for Success"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `duplicateSubmissionUrl` — `<STRING>`; —; No; —; —; maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[advanced.enableDuplicatePageSubmissions] = false [explicit]`;

### serverCache

- `caching` — `<STRING>`; —; Yes; `false`; `<enum:[false:"Disabled", true:"Enabled", cacheByUser:"Cache By User", cacheBySession:"Cache By Session"]>`; —; `app[userInterface.globalPage] != current page ID`;
- `cacheTimeout` — `<STRING>`; —; Yes; `6Hours`; `<enum:[10Seconds:"10 seconds", 1Minute:"1 minute", 10Minutes:"10 minutes", 30Minutes:"30 minutes", 1Hour:"1 hour", 2Hours:"2 hours", 3Hours:"3 hours", 4Hours:"4 hours", 6Hours:"6 hours", 12Hours:"12 hours", 1Day:"1 day", 2Days:"2 days", 3Days:"3 days", 4Days:"4 days", 1Week:"1 week", 2Weeks:"2 weeks", 4Weeks:"4 Weeks", 10Weeks:"10 Weeks", 1Year:"1 Year"]>`; —; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]`;
- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and (`page[serverCache.type] = rowsReturned` or `page[serverCache.type] = noRowsReturned`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and `page[serverCache.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and `page[serverCache.type] = expression` and `page[serverCache.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and `page[serverCache.type] = expression` and `page[serverCache.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and `page[serverCache.type] = expression` and `page[serverCache.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and `page[serverCache.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and `page[serverCache.type] = functionBody` and `page[serverCache.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and `page[serverCache.type] = functionBody` and `page[serverCache.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and (`page[serverCache.type] = request=Value` or `page[serverCache.type] = request!=Value` or `page[serverCache.type] = requestIsContainedInValue` or `page[serverCache.type] = requestIsNotContainedInValue` or `page[serverCache.type] = currentLanguageIsContainedInValue` or `page[serverCache.type] = currentLanguageIsNotContainedInValue` or `page[serverCache.type] = currentLanguage!=value` or `page[serverCache.type] = currentLanguage=value` or `page[serverCache.type] = cgiEnvDadName=value` or `page[serverCache.type] = cgiEnvDadName!=value` or `page[serverCache.type] = cgiEnvServerName=value` or `page[serverCache.type] = cgiEnvServerName!=value` or `page[serverCache.type] = cgiEnvHttpHost=value` or `page[serverCache.type] = cgiEnvHttpHost!=value` or `page[serverCache.type] = item=value` or `page[serverCache.type] = item!=value` or `page[serverCache.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `page[serverCache.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `page[serverCache.type] = userPreference=value` or `page[serverCache.type] = userPreference!=value` or `page[serverCache.type] = textIsContainedInValue` or `page[serverCache.type] = textIsNotContainedInValue` or `page[serverCache.type] = text=value` or `page[serverCache.type] = text!=value`);
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and (`page[serverCache.type] = item=value` or `page[serverCache.type] = item!=value` or `page[serverCache.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `page[serverCache.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `page[serverCache.type] = itemIsNull` or `page[serverCache.type] = itemIsNotNull` or `page[serverCache.type] = itemIsZero` or `page[serverCache.type] = itemIsNotZero` or `page[serverCache.type] = itemIsNullOrZero` or `page[serverCache.type] = itemIsNotNullAndNotZero` or `page[serverCache.type] = itemContainsNoSpaces` or `page[serverCache.type] = itemIsNumeric` or `page[serverCache.type] = itemIsNotNumeric` or `page[serverCache.type] = itemIsAlphanumeric` or `page[serverCache.type] = itemIsInColonDelimitedList` or `page[serverCache.type] = itemIsNotInColonDelimitedList` or `page[serverCache.type] = textIsContainedInItem`);
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and (`page[serverCache.type] = userPreference=value` or `page[serverCache.type] = userPreference!=value`);
- `page` — `<INTEGER>`; —; Yes; —; —; —; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and (`page[serverCache.type] = currentPage=page` or `page[serverCache.type] = currentPage!=page`);
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and (`page[serverCache.type] = currentPageInList` or `page[serverCache.type] = currentPageNotInList`);
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and (`page[serverCache.type] = textIsContainedInItem` or `page[serverCache.type] = textIsContainedInValue` or `page[serverCache.type] = textIsNotContainedInValue` or `page[serverCache.type] = text=value` or `page[serverCache.type] = text!=value`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `app[userInterface.globalPage] != current page ID` and `page[serverCache.caching] != false [explicit]` and (`page[serverCache.type] = itemIsInColonDelimitedList` or `page[serverCache.type] = itemIsNotInColonDelimitedList`);

### errorHandling

- `inLineErrorNotificationText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `app[userInterface.globalPage] != current page ID`;
- `errorHandlingFunctionName` — `<STRING>`; —; No; —; —; maxLength=255; `app[userInterface.globalPage] != current page ID`;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `app[userInterface.globalPage] != current page ID`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; `app[userInterface.globalPage] != current page ID`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
