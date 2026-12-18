# column

- componentType: `column`
- identifierRequired: true
- identifierProperty: `columnName`
- appliesWhen: `region[identification.type] = tabform`

## Properties

### identification (direct group)

- `columnName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=128; —;
- `reportColumnQueryId` — `<STRING>`; —; No; —; —; maxLength=4; —;
- `derivedColumn` — `<STRING>`; —; No; —; —; maxLength=4; —;
- `type` — `<STRING>`; —; Yes; `plainText`; `<enum:[rowSelector:"Row Selector", plainText:"Plain Text", plainTextSavesState:"Plain Text (saves state)", plainTextBasedOnLov:"Plain Text (based on List of Values)", link:"Link", displayImage:"Display Image", downloadBlob:"Download BLOB", percentGraph:"Percent Graph", textField:"Text Field", textArea:"Text Area", selectList:"Select List", popupLovShowsDisplaysValue:"Popup LOV (shows displays value)", popupLovShowsReturnValue:"Popup LOV (shows return value)", radioGroup:"Radio Group", simpleCheckbox:"Simple Checkbox", datePicker:"Date Picker", datePickerClassic:"Date Picker (Classic)", hidden:"Hidden", hiddenSavesState:"Hidden (saves state)"]>`; deprecatedValues=datePickerClassic; —;

### heading

- `heading` — `<STRING>`; —; No; —; —; maxLength=4000; `column[identification.type] != hidden` and `column[identification.type] != hiddenSavesState`;
- `alignment` — `<STRING>`; —; Yes; `start`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `column[identification.type] != hidden` and `column[identification.type] != hiddenSavesState`;

### lov

- `type` — `<STRING>`; —; Yes; —; `<enum:[sharedComponent:"Shared Component", sqlQuery:"SQL Query", staticValues:"Static Values", functionBody:"Function Body returning SQL Query"]>`; —; `column[identification.type] = plainTextBasedOnLov [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`;
- `lov` — `<@lov>`; —; Yes; —; —; lovType=COMPONENT; `column[lov.type] = sharedComponent` and (`column[identification.type] = plainTextBasedOnLov [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[lov.type] = sqlQuery` and (`column[identification.type] = plainTextBasedOnLov [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`);
- `staticValues` — `<STRING>`; —; Yes; `STATIC:Display1\;Return1,Display2\;Return2`; —; multiline, fenceLanguage=none, maxLength=4000; `column[lov.type] = staticValues` and (`column[identification.type] = plainTextBasedOnLov [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `column[lov.type] = functionBody` and (`column[identification.type] = plainTextBasedOnLov [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `column[lov.type] = functionBody` and `column[lov.language] = plsql [explicit]` and (`column[identification.type] = plainTextBasedOnLov [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `column[lov.type] = functionBody` and `column[lov.language] = javaScript-mle [explicit]` and (`column[identification.type] = plainTextBasedOnLov [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`);
- `checkboxValues` — `<STRING>`; —; Yes; —; —; —; `column[identification.type] = simpleCheckbox [explicit]`;
- `displayExtraValues` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]`;
- `displayNullValue` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`;
- `nullDisplayValue` — `<STRING>`; —; No; —; —; maxLength=255; `column[lov.displayNullValue] = true [explicit]` and (`column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`);
- `nullReturnValue` — `<STRING>`; —; No; —; —; maxLength=255; `column[lov.displayNullValue] = true [explicit]` and (`column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`);

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `columnAlignment` — `<STRING>`; —; Yes; `start`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `column[identification.type] != hidden` and `column[identification.type] != hiddenSavesState`;

### accessibility

- `valueIdentifiesRow` — `<BOOLEAN>`; —; Yes; `false`; —; —; `column[identification.type] != hidden` and `column[identification.type] != hiddenSavesState` and `column[identification.type] != percentGraph` and `column[identification.type] != rowSelector`;
- `imageDescription` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = displayImage [explicit]`;

### appearance

- `formatMask` — `<STRING>`; Enter the format mask to apply to this column.     You can type in the format mask or pick from the predefined list, based on a sample representation of how that format mask is displayed.     It is important that number format masks are only applied to columns that contain numbers and date format masks are only applied to columns that contain dates.     Otherwise, a runtime error is raised when any record contains a value that can not be converted using the specified format mask.; No; —; —; maxLength=255; `column[identification.type] = plainText [explicit]` or `column[identification.type] = link [explicit]` or `column[identification.type] = plainTextSavesState [explicit]` or `column[identification.type] = textField [explicit]` or `column[identification.type] = datePicker [explicit]`;
- `formatMask` — `<STRING>`; —; Yes; —; `<enum:[useAppDateFormat:"Use Application Date Format", useAppFormatMask:"Use Application Format Mask", useItemFormatMask:"Use Item Format Mask", ddMmYyyy:"DD-MM-YYYY", ddMmYyyyHhMi:"DD-MM-YYYY HH:MI", ddMmYyyyHh24Mi:"DD-MM-YYYY HH24:MI", ddMonRr:"DD-MON-RR", ddMonRrHhMi:"DD-MON-RR HH:MI", ddMonRrHh24Mi:"DD-MON-RR HH24:MI", ddMonYyyy:"DD-MON-YYYY", ddMonYyyyHhMi:"DD-MON-YYYY HH:MI", ddMonYyyyHh24Mi:"DD-MON-YYYY HH24:MI", mmDdYyyy:"MM/DD/YYYY", mmDdYyyyHhMi:"MM/DD/YYYY HH:MI", mmDdYyyyHh24Mi:"MM/DD/YYYY HH24:MI", rrMonDd:"RR-MON-DD", rrMonDdHhMi:"RR-MON-DD HH:MI", rrMonDdHh24Mi:"RR-MON-DD HH24:MI", yyyyDdMm:"YYYY.DD.MM", yyyyDdMmHhMi:"YYYY.DD.MM HH:MI", yyyyDdMmHh24Mi:"YYYY.DD.MM HH24:MI", yyyyMmDd:"YYYY-MM-DD", yyyyMmDdHhMi:"YYYY-MM-DD HH:MI", yyyyMmDdHh24Mi:"YYYY-MM-DD HH24:MI"]>`; —; `column[identification.type] = datePickerClassic [explicit]`;
- `backgroundColor` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = percentGraph [explicit]`;
- `foregroundColor` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = percentGraph [explicit]`;
- `barWidth` — `<INTEGER>`; —; No; —; —; —; `column[identification.type] = percentGraph [explicit]`;
- `width` — `<NUMBER>`; —; No; —; —; —; `column[identification.type] = textField [explicit]` or `column[identification.type] = textArea [explicit]` or `column[identification.type] = datePickerClassic [explicit]` or `column[identification.type] = datePicker [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]`;
- `height` — `<NUMBER>`; —; No; —; —; —; `column[identification.type] = textArea [explicit]`;
- `viewFileAs` — `<STRING>`; —; Yes; `attachment`; `<enum:[attachment:"Attachment", inline:"Inline"]>`; —; `column[identification.type] = downloadBlob [explicit]`;
- `template` — `<@fieldTemplate>`; Choose the field template to be used when rendering the tabular form field. When no template is selected, the field is rendered using the default accessibility compliant label.; No; —; `<enum:[@/hidden, @/optional, @/optional-above, @/optional-floating, @/required, @/required-above, @/required-floating]>`; —; `column[identification.type] = plainTextSavesState [explicit]` or `column[identification.type] = textField [explicit]` or `column[identification.type] = textArea [explicit]` or `column[identification.type] = datePickerClassic [explicit]` or `column[identification.type] = datePicker [explicit]` or `column[identification.type] = hiddenSavesState [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]` or `column[identification.type] = simpleCheckbox [explicit]`;
- `downloadText` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = downloadBlob [explicit]`;

### blobAttributes

- `tableOwner` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage [explicit]` or `column[identification.type] = downloadBlob [explicit]`;
- `tableName` — `<STRING>`; —; Yes; —; —; —; `column[identification.type] = displayImage [explicit]` or `column[identification.type] = downloadBlob [explicit]`;
- `blobColumn` — `<STRING>`; —; Yes; —; —; —; `column[identification.type] = displayImage [explicit]` or `column[identification.type] = downloadBlob [explicit]`;
- `primaryKeyColumn1` — `<STRING>`; —; Yes; —; —; —; `column[identification.type] = displayImage [explicit]` or `column[identification.type] = downloadBlob [explicit]`;
- `primaryKeyColumn2` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage [explicit]` or `column[identification.type] = downloadBlob [explicit]`;
- `mimeTypeColumn` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage [explicit]` or `column[identification.type] = downloadBlob [explicit]`;
- `filenameColumn` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage [explicit]` or `column[identification.type] = downloadBlob [explicit]`;
- `lastUpdatedColumn` — `<STRING>`; —; No; —; —; —; `column[identification.type] = displayImage [explicit]` or `column[identification.type] = downloadBlob [explicit]`;
- `charSetColumn` — `<STRING>`; —; No; —; —; —; `column[identification.type] = downloadBlob [explicit]`;

### link

- `target` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `column[identification.type] = link [explicit]` or `column[identification.type] = percentGraph [explicit]`;
- `linkText` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[link.target] is present` and (`column[identification.type] = link [explicit]` or `column[identification.type] = percentGraph [explicit]`);
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=4000; `column[link.target] is present` and (`column[identification.type] = link [explicit]` or `column[identification.type] = percentGraph [explicit]`);

### element

- `numberOfColumns` — `<INTEGER>`; —; No; —; —; —; `column[identification.type] = radioGroup [explicit]`;

### columnFormatting

- `htmlExpression` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `column[identification.type] = plainText [explicit]`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `column[identification.type] = plainText [explicit]` or `column[identification.type] = link [explicit]` or `column[identification.type] = percentGraph [explicit]`;
- `cssStyle` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `column[identification.type] = plainText [explicit]` or `column[identification.type] = link [explicit]` or `column[identification.type] = percentGraph [explicit]`;
- `highlightWords` — `<STRING>`; —; No; —; —; maxLength=255; `column[identification.type] = plainText [explicit]`;

### default

- `type` — `<STRING>`; —; No; —; `<enum:[item:"Item", plsqlExpression:"PL/SQL Expression"]>`; —; `column[identification.type] = plainTextSavesState [explicit]` or `column[identification.type] = datePickerClassic [explicit]` or `column[identification.type] = datePicker [explicit]` or `column[identification.type] = textField [explicit]` or `column[identification.type] = textArea [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = hiddenSavesState [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]` or `column[identification.type] = simpleCheckbox [explicit]` or `column[identification.type] = rowSelector [explicit]`;
- `item` — `<STRING>`; —; Yes; —; —; textCase=UPPER; `column[default.type] = item` and (`column[identification.type] = plainTextSavesState [explicit]` or `column[identification.type] = datePickerClassic [explicit]` or `column[identification.type] = datePicker [explicit]` or `column[identification.type] = textField [explicit]` or `column[identification.type] = textArea [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = hiddenSavesState [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]` or `column[identification.type] = simpleCheckbox [explicit]` or `column[identification.type] = rowSelector [explicit]`);
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[default.type] = plsqlExpression` and (`column[identification.type] = plainTextSavesState [explicit]` or `column[identification.type] = datePickerClassic [explicit]` or `column[identification.type] = datePicker [explicit]` or `column[identification.type] = textField [explicit]` or `column[identification.type] = textArea [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = hiddenSavesState [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]` or `column[identification.type] = simpleCheckbox [explicit]` or `column[identification.type] = rowSelector [explicit]`);

### primaryKeySource

- `type` — `<STRING>`; —; No; —; `<enum:[existingTrigger:"Existing trigger", plsqlExpression:"PL/SQL Expression", existingSequence:"Existing sequence"]>`; —; `column[identification.type] != rowSelector [explicit]`;
- `name` — `<STRING>`; —; Yes; —; —; maxLength=128; `column[identification.type] != rowSelector [explicit]` and `column[primaryKeySource.type] = existingSequence`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[identification.type] != rowSelector [explicit]` and `column[primaryKeySource.type] = plsqlExpression`;

### sorting

- `defaultSequence` — `<STRING>`; —; No; —; `<enum:[1:"1", 2:"2", 3:"3", 4:"4", 5:"5", 6:"6", 7:"7", 8:"8"]>`; —; `column[identification.type] != rowSelector`;
- `direction` — `<STRING>`; —; No; —; `<enum:[desc:"Descending"]>`; —; `column[identification.type] != rowSelector` and `column[sorting.defaultSequence] is present`;
- `sortable` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[identification.type] != hidden` and `column[identification.type] != rowSelector`;

### exportPrinting

- `includeInExportPrint` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[identification.type] != hidden` and `column[identification.type] != rowSelector`;
- `printWidth` — `<STRING>`; —; No; —; —; maxLength=4000; `column[identification.type] != hidden` and `column[identification.type] != rowSelector` and `column[exportPrinting.includeInExportPrint] = true [explicit]`;

### advanced

- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `column[identification.type] = textField [explicit]` or `column[identification.type] = textArea [explicit]` or `column[identification.type] = datePickerClassic [explicit]` or `column[identification.type] = datePicker [explicit]` or `column[identification.type] = hiddenSavesState [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]` or `column[identification.type] = simpleCheckbox [explicit]`;
- `customAttributes` — `<STRING>`; —; No; —; —; maxLength=2000; `column[identification.type] = textField [explicit]` or `column[identification.type] = textArea [explicit]` or `column[identification.type] = datePickerClassic [explicit]` or `column[identification.type] = datePicker [explicit]` or `column[identification.type] = hiddenSavesState [explicit]` or `column[identification.type] = selectList [explicit]` or `column[identification.type] = radioGroup [explicit]` or `column[identification.type] = popupLovShowsReturnValue [explicit]` or `column[identification.type] = popupLovShowsDisplaysValue [explicit]` or `column[identification.type] = simpleCheckbox [explicit]`;
- `cellWidth` — `<INTEGER>`; —; No; —; —; —; `column[identification.type] != hidden` and `column[identification.type] != hiddenSavesState`;
- `computeSum` — `<BOOLEAN>`; —; Yes; `false`; —; —; `column[identification.type] != hidden` and `column[identification.type] != hiddenSavesState` and `column[identification.type] != rowSelector` and `column[identification.type] != datePickerClassic` and `column[identification.type] != datePicker`;

### uiDefaultsReference

- `tableOwner` — `<STRING>`; —; No; —; —; —; `column[identification.derivedColumn] = N`;
- `tableName` — `<STRING>`; —; No; —; —; —; —;
- `column` — `<STRING>`; —; No; —; —; —; —;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[serverSideCondition.type] = rowsReturned` or `column[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `column[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `column[serverSideCondition.type] = expression` and `column[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `column[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `column[serverSideCondition.type] = functionBody` and `column[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `column[serverSideCondition.type] = functionBody` and `column[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[serverSideCondition.type] = request=Value` or `column[serverSideCondition.type] = request!=Value` or `column[serverSideCondition.type] = requestIsContainedInValue` or `column[serverSideCondition.type] = requestIsNotContainedInValue` or `column[serverSideCondition.type] = currentLanguageIsContainedInValue` or `column[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `column[serverSideCondition.type] = currentLanguage!=value` or `column[serverSideCondition.type] = currentLanguage=value` or `column[serverSideCondition.type] = cgiEnvDadName=value` or `column[serverSideCondition.type] = cgiEnvDadName!=value` or `column[serverSideCondition.type] = cgiEnvServerName=value` or `column[serverSideCondition.type] = cgiEnvServerName!=value` or `column[serverSideCondition.type] = cgiEnvHttpHost=value` or `column[serverSideCondition.type] = cgiEnvHttpHost!=value` or `column[serverSideCondition.type] = item=value` or `column[serverSideCondition.type] = item!=value` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `column[serverSideCondition.type] = textIsContainedInValue` or `column[serverSideCondition.type] = textIsNotContainedInValue` or `column[serverSideCondition.type] = text=value` or `column[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `column[serverSideCondition.type] = item=value` or `column[serverSideCondition.type] = item!=value` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `column[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `column[serverSideCondition.type] = itemIsNull` or `column[serverSideCondition.type] = itemIsNotNull` or `column[serverSideCondition.type] = itemIsZero` or `column[serverSideCondition.type] = itemIsNotZero` or `column[serverSideCondition.type] = itemIsNullOrZero` or `column[serverSideCondition.type] = itemIsNotNullAndNotZero` or `column[serverSideCondition.type] = itemContainsNoSpaces` or `column[serverSideCondition.type] = itemIsNumeric` or `column[serverSideCondition.type] = itemIsNotNumeric` or `column[serverSideCondition.type] = itemIsAlphanumeric` or `column[serverSideCondition.type] = itemIsInColonDelimitedList` or `column[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `column[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `column[serverSideCondition.type] = userPreference=value` or `column[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `column[serverSideCondition.type] = currentPage=page` or `column[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `column[serverSideCondition.type] = currentPageInList` or `column[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `column[serverSideCondition.type] = textIsContainedInItem` or `column[serverSideCondition.type] = textIsContainedInValue` or `column[serverSideCondition.type] = textIsNotContainedInValue` or `column[serverSideCondition.type] = text=value` or `column[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `column[serverSideCondition.type] = itemIsInColonDelimitedList` or `column[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;
- `escapeSpecialChars` — `<BOOLEAN>`; —; Yes; `true`; —; —; `column[identification.type] = plainText [explicit]` or `column[identification.type] = link [explicit]` or `column[identification.type] = hidden [explicit]` or `column[identification.type] = plainTextBasedOnLov [explicit]`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
