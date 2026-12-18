# plugin-variants/interactiveGrid

- componentType: `region`
- identifierRequired: true
- identifierProperty: `staticId`

## Required child components

Counts apply only when the stated condition is satisfied. Conditions refer to component metadata, not APEXLang properties to emit.

- [savedReport](../../saved-report-c1/saved-report-c1.md): minimum 1; when `region[identification.type] = interactiveGrid`

## Properties

### componentAppearance

- `display` — `<STRING>`; —; Yes; —; `<enum:[report:"Multiple (Report)", partial:"Single (Partial)", regionOnly:"Region Only"]>`; —; ?;
- `cssClasses` — `<STRING>`; Enter classes to add to this component. You may add multiple classes by separating them with spaces.; No; —; —; acceptsArray, maxLength=255; ?;
- `showNullValuesAs` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `selectFirstRow` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `fixedRowHeight` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### edit

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `allowedOperations` — `<STRING>`; —; No; —; `<enum:[add:"Add Row", update:"Update Row", delete:"Delete Row"]>`; acceptsArray; `attributes[edit.enabled] = true [explicit]`;
- `allowedRowOperationsColumn` — `<STRING>`; —; No; —; —; —; `attributes[edit.enabled] = true [explicit]` and (`attributes[edit.allowedOperations] = update` or `attributes[edit.allowedOperations] = delete`);
- `lostUpdateType` — `<STRING>`; —; Yes; `rowValues`; `<enum:[rowValues:"Row Values", rowVersionColumn:"Row Version Column"]>`; —; `attributes[edit.enabled] = true [explicit]`;
- `rowVersionColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[edit.enabled] = true [explicit]` and `attributes[edit.lostUpdateType] = rowVersionColumn [explicit]`;
- `addRowIfEmpty` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[edit.enabled] = true [explicit]` and `attributes[edit.allowedOperations] = add`;
- `enabled` — `<BOOLEAN>`; Specify whether end users can edit this Form region.         Note - When the Form region is made editable a process is automatically created to process the row.; Yes; `false`; —; —; `region[identification.type] satisfies: Is Editable`;
- `allowedOperations` — `<STRING>`; Check which data manipulation language (DML) operations are supported. This process will perform DML operations based on the Database Action attribute of the button to submit the page. If that attribute is not set, the operation will be determined by the button Request value, which is set based on the Button Name, as follows:  Add Row is triggered by Request Values: INSERT, CREATE, CREATE_AGAIN, CREATEAGAIN Update Row is triggered by Request Values: SAVE, APPLY CHANGES, UPDATE, UPDATE ROW, CHANGE, APPLY, APPLY%CHANGES%, GET_NEXT%, GET_PREV% Delete Row is triggered by Request Values: DELETE, REMOVE, DELETE ROW, DROP ; No; —; `<enum:[add:"Add Row", update:"Update Row", delete:"Delete Row"]>`; acceptsArray; `region[identification.type] satisfies: Is Editable` and `attributes[edit.enabled] = true [explicit]`;

### identification (direct group)

- `name` — `<STRING>`; Enter a region name. The region name is required, it is used by Page Designer to identify the region on the tree view and the grid layout view. The region name is used as the runtime region title, if the title attribute is empty.; Yes; —; —; maxLength=255; —;
- `title` — `<STRING>`; Enter a region title. The region title is optional, it only displays when it is defined in the region template.; No; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[interactiveGrid:"Interactive Grid"]>`; —; —;

### page

- `size` — `<STRING>`; —; Yes; `letter`; `<enum:[letter:"Letter", legal:"Legal", tabloid:"Tabloid", a4:"A4", a3:"A3", custom:"Custom"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `orientation` — `<STRING>`; —; Yes; `landscape`; `<enum:[portrait:"Portrait", landscape:"Landscape"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `units` — `<STRING>`; —; Yes; `inches`; `<enum:[inches:"Inches", millimeters:"Millimeters", centimeters:"Centimeters", points:"Points"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `width` — `<NUMBER>`; —; Yes; `11`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `height` — `<NUMBER>`; —; Yes; `8.5`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `borderWidth` — `<NUMBER>`; —; No; —; —; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `borderColor` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);

### editAuthorization

- `add` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `attributes[edit.enabled] = true [explicit]` and `attributes[edit.allowedOperations] = add`;
- `update` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `attributes[edit.enabled] = true [explicit]` and `attributes[edit.allowedOperations] = update`;
- `delete` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `attributes[edit.enabled] = true [explicit]` and `attributes[edit.allowedOperations] = delete`;

### pageHeader

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontWeight` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontSize` — `<INTEGER>`; —; Yes; `12`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `alignment` — `<STRING>`; —; Yes; `center`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `pageHeaderText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);

### performance

- `lazyLoading` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `lazyLoading` — `<BOOLEAN>`; —; Yes; `false`; —; —; `region[identification.type] = interactiveGrid` and `region[source.location] is present [explicit]` or `region[identification.type] satisfies: Lazy Loading Always`;

### source

- `location` — `<STRING>`; —; Conditional; `localDatabase`; `<enum:[localDatabase:"Local Database", restEnabledSql:"REST Enabled SQL", restSource:"REST Source", jsonDualityView:"JSON Duality View", jsonSource:"JSON Source", sampleData:"Sample Data"]>`; metadataRequired={"hasToExist":false,"operator":"OR","conditions":[{"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"94","hasToExist":true,"type":"STARTS_WITH","value":"TMPL_"},{"hasToExist":true,"type":"EXISTS","componentTypeId":"7000","condition":{"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"243","hasToExist":true,"type":"EQUALS","value":"REPORT"}]}}]},{"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"94","hasToExist":true,"type":"NOT_STARTS_WITH","value":"TMPL_"},{"propertyId":"94","hasToExist":true,"type":"FEATURE_IS_REQUIRED","value":"SOURCE_LOCATION"}]}]}; `region[identification.type] = interactiveGrid`;
- `remoteServer` — `<@restEnabledSqlDatabase>`; —; Yes; —; —; lovType=COMPONENT; `region[identification.type] = interactiveGrid` and `region[source.location] = restEnabledSql [explicit]`;
- `sampleData` — `<STRING>`; —; Yes; —; `<enum:[employees:"Employees", tasks:"Tasks", products:"Products", projects:"Projects"]>`; —; `region[identification.type] = interactiveGrid` and `region[source.location] = sampleData [explicit]`;
- `type` — `<STRING>`; —; Yes; `tableView`; `<enum:[tableView:"Table / View", sqlQuery:"SQL Query", functionBody:"Function Body returning SQL Query", propertyGraph:"Property Graph"]>`; —; `region[identification.type] = interactiveGrid` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `tableOwner` — `<STRING>`; —; No; —; —; —; `region[identification.type] = interactiveGrid` and `region[source.type] = tableView [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `tableName` — `<STRING>`; —; Yes; —; —; maxLength=128; `region[identification.type] = interactiveGrid` and `region[source.type] = tableView [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `includeRowidColumn` — `<BOOLEAN>`; —; Yes; `false`; —; —; `region[identification.type] = interactiveGrid` and `region[source.location] = restEnabledSql [explicit]` and `region[source.type] = tableView [explicit]` or `?`;
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `region[identification.type] = interactiveGrid` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`) and (`region[source.type] = tableView [explicit]` or `region[source.type] = propertyGraph [explicit]`);
- `graphOwner` — `<STRING>`; —; No; —; —; —; `region[identification.type] = interactiveGrid` and `region[source.type] = propertyGraph [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `graphName` — `<STRING>`; —; Yes; —; —; —; `region[identification.type] = interactiveGrid` and `region[source.type] = propertyGraph [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `matchClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `region[identification.type] = interactiveGrid` and `region[source.type] = propertyGraph [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `columnsClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `region[identification.type] = interactiveGrid` and `region[source.type] = propertyGraph [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `orderByClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=255; `region[identification.type] = interactiveGrid` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`) and (`region[source.type] = tableView [explicit]` or `region[source.type] = propertyGraph [explicit]`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `region[identification.type] = interactiveGrid` and `region[source.type] = sqlQuery [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `region[identification.type] = interactiveGrid` and `region[source.type] = functionBody [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `region[identification.type] = interactiveGrid` and `region[source.type] = functionBody [explicit]` and `region[source.language] = plsql [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `region[identification.type] = interactiveGrid` and `region[source.type] = functionBody [explicit]` and `region[source.language] = javaScript-mle [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `restSource` — `<@restDataSource>`; —; Yes; —; —; lovType=COMPONENT; `region[identification.type] = interactiveGrid` and `region[source.location] = restSource [explicit]`;
- `jsonDualityView` — `<@jsonDualityView>`; —; Yes; —; —; lovType=COMPONENT; `region[identification.type] = interactiveGrid` and `region[source.location] = jsonDualityView [explicit]`;
- `jsonSource` — `<@jsonSource>`; —; Yes; —; —; lovType=COMPONENT; `region[identification.type] = interactiveGrid` and `region[source.location] = jsonSource [explicit]`;
- `pageItemsToSubmit` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000, textCase=UPPER; `region[identification.type] = interactiveGrid`;
- `optimizerHint` — `<STRING>`; —; No; —; —; maxLength=255; `region[identification.type] = interactiveGrid` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]` or `region[source.location] = restSource [explicit]` or `region[source.location] = jsonDualityView [explicit]` or `region[source.location] = jsonSource [explicit]`);

### columnHeadings

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontWeight` — `<STRING>`; —; Yes; `bold`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontSize` — `<INTEGER>`; —; Yes; `10`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `backgroundColor` — `<STRING>`; —; Yes; `#EEEEEE`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);

### pagination

- `type` — `<STRING>`; —; Yes; `scroll`; `<enum:[page:"Page", scroll:"Scroll"]>`; —; —;
- `showTotalCount` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `type` — `<STRING>`; —; Yes; `page`; `<enum:[page:"Page", scroll:"Scroll"]>`; —; `attributes[componentAppearance.display] = report`;
- `entitiesPerPage` — `<INTEGER>`; —; Yes; `15`; —; —; `attributes[componentAppearance.display] = report` and `attributes[pagination.type] = page [explicit]`;
- `initialEntitiesCount` — `<INTEGER>`; —; No; —; —; —; `attributes[componentAppearance.display] = report` and `attributes[pagination.type] = scroll [explicit]`;
- `showTotalCount` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[componentAppearance.display] = report`;

### messages

- `whenNoDataFound` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `whenNoDataFound` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[componentAppearance.display] = report` or `?`;
- `noDataFoundIcon` — `<STRING>`; —; No; —; —; maxLength=4000; `attributes[componentAppearance.display] = report` and `attributes[messages.whenNoDataFound] is present` or `?`;

### toolbar

- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `controls` — `<STRING>`; —; No; —; `<enum:[searchCol:"Search Column Selection", searchField:"Search Field", actionsMenu:"Actions Menu", resetButton:"Reset Button", saveButton:"Save Button"]>`; acceptsArray; `attributes[toolbar.show] = true [explicit]`;
- `addButtonLabel` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[toolbar.show] = true [explicit]` and `attributes[edit.enabled] = true [explicit]` and `attributes[edit.allowedOperations] = add`;

### columns

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontWeight` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontSize` — `<INTEGER>`; —; Yes; `10`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `backgroundColor` — `<STRING>`; —; Yes; `#FFFFFF`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);

### enableUsersTo

- `savePublicReport` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `savePublicReportAuthorization` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `attributes[enableUsersTo.savePublicReport] = true [explicit]`;
- `flashback` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `defineChartView` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `download` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### pageFooter

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontWeight` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontSize` — `<INTEGER>`; —; Yes; `12`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `alignment` — `<STRING>`; —; Yes; `center`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);
- `pageFooterText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[enableUsersTo.download] = true [explicit]` and (`attributes[download.formats] = excel` or `attributes[download.formats] = pdf`);

### download

- `authorization` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `attributes[enableUsersTo.download] = true [explicit]`;
- `formats` — `<STRING>`; —; No; —; `<enum:[csv:"CSV", html:"HTML", pdf:"PDF", excel:"Excel"]>`; acceptsArray; `attributes[enableUsersTo.download] = true [explicit]`;
- `sendAsEmail` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[enableUsersTo.download] = true [explicit]`;
- `csvSeparator` — `<STRING>`; —; No; —; —; maxLength=2; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = csv`;
- `csvEnclosedBy` — `<STRING>`; —; No; —; —; maxLength=1; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = csv`;
- `filename` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]`;
- `supplementalText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] is present`;

### heading

- `fixedTo` — `<STRING>`; —; Yes; `page`; `<enum:[none:"None", region:"Region", page:"Page"]>`; —; —;
- `fixedReportHeight` — `<INTEGER>`; —; Yes; —; —; —; `attributes[heading.fixedTo] = region [explicit]`;
- `type` — `<STRING>`; —; Yes; `customHeadings`; `<enum:[columnNames:"Column Names", columnNamesInitcap:"Column Names (InitCap)", customHeadings:"Custom Headings", plsqlFunctionBody:"PL/SQL Function Body", none:"None"]>`; —; `region[identification.type] satisfies: Has "Heading" Column Attribute`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `region[identification.type] satisfies: Has "Heading" Column Attribute` and `attributes[heading.type] = plsqlFunctionBody [explicit]`;

### iconView

- `show` — `<BOOLEAN>`; Specify whether the Icon View is enabled. Selecting On adds a View Icons icon to the Search bar for interactive reports, or to the interactive grid View button, enabling users to access this view.; Yes; `false`; —; —; —;
- `custom` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[iconView.show] = true [explicit]`;
- `customIcon` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = true [explicit]`;
- `iconType` — `<STRING>`; —; Yes; `iconCssClasses`; `<enum:[imageInUrl:"Image in URL", iconCssClasses:"Icon CSS Classes"]>`; —; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]`;
- `iconUrl` — `<STRING>`; —; Yes; —; —; —; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]` and `attributes[iconView.iconType] = imageInUrl [explicit]`;
- `icon` — `<STRING>`; —; Yes; —; —; —; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]` and `attributes[iconView.iconType] = iconCssClasses [explicit]`;
- `iconAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]` and `attributes[iconView.iconType] = imageInUrl [explicit]`;
- `linkTarget` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `attributes[iconView.show] = true [explicit]`;
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.linkTarget] is present` and `attributes[iconView.custom] = false [explicit]`;
- `labelColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]`;

### orderBy

- `type` — `<STRING>`; —; No; —; `<enum:[staticValue:"Static Value", item:"Item"]>`; —; `region[identification.type] = interactiveGrid` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`) and (`region[source.type] = tableView` or `region[source.type] = propertyGraph` or `region[source.type] = sqlQuery` or `region[source.type] = functionBody` or `region[source.type] = $NULL$`) or `?`;
- `orderByClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `region[identification.type] = interactiveGrid` and `region[orderBy.type] = staticValue` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`) and (`region[source.type] = tableView` or `region[source.type] = sqlQuery` or `region[source.type] = functionBody` or `region[source.type] = $NULL$` or `region[source.type] = propertyGraph`) or `?`;
- `item` — `<COMPLEX>`; —; Yes; —; —; complexFields={itemName:STRING [required, maxLength=255, textCase=UPPER], orderBys:KEY-VALUES<STRING,STRING> [required]}; `region[identification.type] = interactiveGrid` and `region[orderBy.type] = item` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`) and (`region[source.type] = tableView` or `region[source.type] = sqlQuery` or `region[source.type] = functionBody` or `region[source.type] = $NULL$` or `region[source.type] = propertyGraph`) or `?`;

### media

- `position` — `<STRING>`; —; Yes; `body`; `<enum:[first:"First", body:"Body", background:"As Background Image"]>`; —; `?`;

### detailView

- `show` — `<BOOLEAN>`; Specify whether the Detail View is enabled. Selecting On adds a View Details icon to the Search bar for interactive reports, or to the interactive grid View button, enabling users to access this view.; Yes; `false`; —; —; —;
- `beforeRows` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[detailView.show] = true [explicit]`;
- `forEachRow` — `<STRING>`; Enter the body for report rows in the Detail View. The following substitution strings are available:  &&lt\;COLUMN_NAME&gt\;. - substitution strings for column names. &&lt\;COLUMN_NAME&gt\;_LABEL. - substitution strings for column labels. &APEX$ROW_ID. - the record identifier for the row. &APEX$ROW_INDEX. - the record display sequence number. &APEX$ROW_STATE_CLASSES. - the record state such as is-inserted or is-deleted.  ; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[detailView.show] = true [explicit]`;
- `afterRows` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[detailView.show] = true [explicit]`;

### dataProfile

- `nestedRows` — `<@dataProfileColumn>`; —; No; —; —; lovType=COMPONENT; `region[identification.type] = interactiveGrid` and (`region[source.location] = restSource [explicit]` or `region[source.location] = jsonDualityView [explicit]` or `region[source.location] = jsonSource [explicit]`);

### componentAdvanced

- `oracleTextIndexColumn` — `<STRING>`; —; No; —; —; —; —;
- `emailFromAddress` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `initJavaScriptFunction` — `<STRING>`; Enter a JavaScript function that takes a configuration object for the Interactive Grid, modifies the object, and returns it. This allows advanced customization of the Interactive Grid appearance, features, and behavior including toolbar, menus, and actions.; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; —;
- `initJavaScriptFunction` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; `region[identification.type] satisfies: Has "Initialization JavaScript Code" Attribute`;

### restSynchronization

- `useLocalTable` — `<BOOLEAN>`; —; Yes; `false`; —; —; `region[identification.type] = interactiveGrid` and `region[source.location] = restSource [explicit]`;

### externalFilterAndOrderBy

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `region[identification.type] = interactiveGrid` and `region[source.location] = restSource [explicit]` and `region[source.restSource] is present` and (`region[restSynchronization.useLocalTable] = false` or `region[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `filter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `region[identification.type] = interactiveGrid` and `region[source.location] = restSource [explicit]` and `region[source.restSource] is present` and `region[externalFilterAndOrderBy.enabled] = true [explicit]` and (`region[restSynchronization.useLocalTable] = false` or `region[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `orderByType` — `<STRING>`; —; No; —; `<enum:[staticValue:"Static Value", item:"Item"]>`; —; `region[identification.type] = interactiveGrid` and `region[source.location] = restSource [explicit]` and `region[source.restSource] is present` and `region[externalFilterAndOrderBy.enabled] = true [explicit]` and (`region[restSynchronization.useLocalTable] = false` or `region[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `orderBy` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=255; `region[identification.type] = interactiveGrid` and `region[source.location] = restSource [explicit]` and `region[source.restSource] is present` and `region[externalFilterAndOrderBy.enabled] = true [explicit]` and `region[externalFilterAndOrderBy.orderByType] = staticValue` and (`region[restSynchronization.useLocalTable] = false` or `region[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `item` — `<COMPLEX>`; —; Yes; —; —; complexFields={itemName:STRING [required, maxLength=255, textCase=UPPER], orderBys:KEY-VALUES<STRING,STRING> [required]}; `region[identification.type] = interactiveGrid` and `region[source.location] = restSource [explicit]` and `region[source.restSource] is present` and `region[externalFilterAndOrderBy.enabled] = true [explicit]` and `region[externalFilterAndOrderBy.orderByType] = item` and (`region[restSynchronization.useLocalTable] = false` or `region[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;
- `orderBy` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=255; `region[identification.type] = interactiveGrid` and `region[source.location] = restSource [explicit]` and `region[source.restSource] is present` and `region[externalFilterAndOrderBy.enabled] = true [explicit]` and (`region[restSynchronization.useLocalTable] = false` or `region[restSynchronization.useLocalTable] = unresolved metadata value $NULL$`) or `?`;

### advanced

- `savedReportMappingIdentifier` — `<STRING>`; —; No; —; —; —; —;
- `htmlDomId` — `<STRING>`; Enter the DOM ID for this region. If defined, this is used as the ID for the region, using the substitution string #DOM_ID#, which can be useful if developing custom JavaScript behavior for the region. If this is not defined, the region generates an internal ID. Note: The template must include the #DOM_ID# substitution string, in order for the region to utilize the DOM ID entered.; No; —; —; maxLength=255, metadataValidation=`{"regExp":"^[^:/,+?^'\" \t\n\r]+$","error":{"en":"Value can not contain whitespace, comma, single quote, double quote or characters :, /, +,?, ^"}}`; —;
- `customAttributes` — `<STRING>`; Enter the value substituted into region attributes. Region templates that contain the substitution string #REGION_ATTRIBUTES# are substituted with this value.; No; —; —; maxLength=2000; `region[identification.type] = interactiveGrid`;
- `regionImage` — `<STRING>`; —; No; —; —; maxLength=255; `region[identification.type] = interactiveGrid`;
- `imageTagAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `region[identification.type] = interactiveGrid` and `region[advanced.regionImage] is present`;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `regionDisplaySelector` — `<BOOLEAN>`; —; Yes; `false`; —; —; `region[identification.type] = interactiveGrid` and `region[appearance.template] is present` or `?`;
- `excludeTitleFromTranslation` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### help

- `helpText` — `<STRING>`; Use this attribute to enter help text for the interactive grid. The entered help text will display along with the default help content under Actions Menu help.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; —;

### localPostProcessing

- `type` — `<STRING>`; —; No; —; `<enum:[whereOrderByClause:"Where/Order By Clause", sqlQuery:"SQL Query", plsqlFunctionBody:"PL/SQL Function Body returning SQL Query"]>`; —; `region[identification.type] = interactiveGrid` and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);
- `whereClause` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, maxLength=4000; `region[identification.type] = interactiveGrid` and `region[localPostProcessing.type] = whereOrderByClause` and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `region[identification.type] = interactiveGrid` and `region[localPostProcessing.type] = sqlQuery` and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `region[identification.type] = interactiveGrid` and `region[localPostProcessing.type] = plsqlFunctionBody` and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `region[identification.type] = interactiveGrid` and `region[localPostProcessing.type] = plsqlFunctionBody` and `region[localPostProcessing.language] = plsql [explicit]` and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `region[identification.type] = interactiveGrid` and `region[localPostProcessing.type] = plsqlFunctionBody` and `region[localPostProcessing.language] = javaScript-mle [explicit]` and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);
- `orderByType` — `<STRING>`; —; No; —; `<enum:[staticValue:"Static Value", item:"Item"]>`; —; `region[identification.type] = interactiveGrid` and `region[localPostProcessing.type] = whereOrderByClause` and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);
- `orderByClause` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=255; `region[identification.type] = interactiveGrid` and `region[localPostProcessing.type] = whereOrderByClause` and `region[localPostProcessing.orderByType] = staticValue` and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);
- `item` — `<COMPLEX>`; —; Yes; —; —; complexFields={itemName:STRING [required, maxLength=255, textCase=UPPER], orderBys:KEY-VALUES<STRING,STRING> [required]}; `region[identification.type] = interactiveGrid` and `region[localPostProcessing.type] = whereOrderByClause` and `region[localPostProcessing.orderByType] = item` and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);
- `orderByItem` — `<COMPLEX>`; —; No; —; —; complexFields={itemName:STRING [required, maxLength=255, textCase=UPPER], orderBys:KEY-VALUES<STRING,STRING> [required]}; `region[identification.type] = interactiveGrid` and (`region[localPostProcessing.type] = sqlQuery` or `region[localPostProcessing.type] = plsqlFunctionBody`) and (`region[source.location] = restSource [explicit]` and `region[source.restSource] is present` or `region[source.location] = jsonDualityView [explicit]` and `region[source.jsonDualityView] is present` or `region[source.location] = jsonSource [explicit]` and `region[source.jsonSource] is present`);

### remoteCache

- `caching` — `<STRING>`; —; No; —; `<enum:[allUsers:"For All Users", user:"By User", session:"By Session"]>`; —; `region[identification.type] = interactiveGrid` and `region[source.location] = restEnabledSql [explicit]`;
- `timeout` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=255; `region[identification.type] = interactiveGrid` and `region[source.location] = restEnabledSql [explicit]` and `region[remoteCache.caching] is present`;

### layout

- `sequence` — `<NUMBER>`; —; Yes; —; —; —; —;
- `parentRegion` — `<@region>`; —; No; —; —; lovType=COMPONENT; —;
- `slot` — `<STRING>`; —; Yes; —; —; lovType=SLOTS; —;
- `startNewLayout` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `startNewRow` — `<BOOLEAN>`; —; Yes; `true`; —; —; `region[layout.startNewLayout] = false`;
- `rowCssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; —;
- `column` — `<STRING>`; —; No; —; —; lovType=GRID_COLUMNS; —;
- `newColumn` — `<BOOLEAN>`; —; Yes; `true`; —; —; `region[layout.startNewLayout] = false` and `region[layout.startNewRow] = false` or `?`;
- `columnSpan` — `<STRING>`; —; No; —; —; lovType=GRID_COLUMNS; —;
- `columnCssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; —;
- `columnAttributes` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; —;

### appearance

- `template` — `<@regionTemplate>`; —; No; —; `<enum:[@/alert, @/blank-with-attributes, @/blank-with-attributes-no-grid, @/buttons-container, @/cards-container, @/carousel-container, @/collapsible, @/content-block, @/hero, @/image, @/inline-dialog, @/inline-drawer, @/inline-popup, @/interactive-report, @/item-container, @/login, @/search-results-container, @/standard, @/tabs-container, @/title-bar, @/wizard-container]>`; —; `region[identification.type] = interactiveGrid`;
- `templateOptions` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; `region[identification.type] = interactiveGrid` and `region[appearance.template] is present`;
- `cssClasses` — `<STRING>`; Enter classes to add to this component. You may add multiple classes by separating them with spaces.; No; —; —; acceptsArray, maxLength=255; `region[identification.type] = interactiveGrid` and `region[appearance.template] is present`;
- `icon` — `<STRING>`; —; No; —; —; maxLength=255; `region[identification.type] = interactiveGrid` and `region[appearance.template] is present`;
- `renderComponents` — `<STRING>`; —; Yes; `aboveContent`; `<enum:[aboveContent:"Above Content", belowContent:"Below Content"]>`; —; `region[identification.type] = interactiveGrid`;

### accessibility

- `useLandmark` — `<BOOLEAN>`; —; Yes; `true`; —; —; `region[identification.type] = interactiveGrid`;
- `landmarkType` — `<STRING>`; —; No; —; `<enum:[banner:"Banner", complementary:"Complementary", contentInfo:"Content Info", form:"Form", main:"Main", navigation:"Navigation", region:"Region", search:"Search"]>`; —; `region[identification.type] = interactiveGrid` and `region[accessibility.useLandmark] = true [explicit]`;
- `landmarkLabel` — `<STRING>`; —; No; —; —; maxLength=255; `region[identification.type] = interactiveGrid` and `region[accessibility.useLandmark] = true [explicit]`;

### image

- `fileUrl` — `<STRING>`; —; Conditional; —; —; maxLength=255, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"217","hasToExist":true,"type":"FEATURES","values":["REGION_IMAGE_URL"]}]}; `region[identification.type] = interactiveGrid`;
- `accessibleDescription` — `<STRING>`; —; No; —; —; maxLength=255; `region[identification.type] = interactiveGrid` and `region[image.fileUrl] is present`;
- `customAttributes` — `<STRING>`; —; No; —; —; maxLength=255; `region[identification.type] = interactiveGrid` and `region[image.fileUrl] is present`;

### masterDetail

- `masterRegion` — `<@region>`; —; No; —; —; lovType=COMPONENT; ?;

### headerAndFooter

- `headerText` — `<STRING>`; Enter HTML text displayed at the top of the region, before the #BODY# content.; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `region[identification.type] = interactiveGrid`;
- `footerText` — `<STRING>`; Enter a region footer that displays directly after the body content, after #BODY# in the region template. You may use shortcuts, as well as the substitution string #TIMING#, to display the time consumed to render the region. For report regions you can use the following pagination substitution strings:    #ROWS_FETCHED#     Shows the number of rows fetched by the reporting engine (the page size). Use these substitution strings to display customized messages to the user.   #TOTAL_ROWS#     Displays the total number of rows that satisfy a SQL query used for a report. For example, Z in rows X - Y of Z   #FIRST_ROW_FETCHED#     The X in rows X - Y of Z   #LAST_ROW_FETCHED#     The Y in rows X - Y of Z ; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `region[identification.type] = interactiveGrid`;

### serverSideCondition

- `type` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `region[serverSideCondition.type] = rowsReturned` or `region[serverSideCondition.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `region[serverSideCondition.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `region[serverSideCondition.type] = expression` and `region[serverSideCondition.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `region[serverSideCondition.type] = expression` and `region[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `region[serverSideCondition.type] = expression` and `region[serverSideCondition.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `region[serverSideCondition.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `region[serverSideCondition.type] = functionBody` and `region[serverSideCondition.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `region[serverSideCondition.type] = functionBody` and `region[serverSideCondition.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `region[serverSideCondition.type] = request=Value` or `region[serverSideCondition.type] = request!=Value` or `region[serverSideCondition.type] = requestIsContainedInValue` or `region[serverSideCondition.type] = requestIsNotContainedInValue` or `region[serverSideCondition.type] = currentLanguageIsContainedInValue` or `region[serverSideCondition.type] = currentLanguageIsNotContainedInValue` or `region[serverSideCondition.type] = currentLanguage!=value` or `region[serverSideCondition.type] = currentLanguage=value` or `region[serverSideCondition.type] = cgiEnvDadName=value` or `region[serverSideCondition.type] = cgiEnvDadName!=value` or `region[serverSideCondition.type] = cgiEnvServerName=value` or `region[serverSideCondition.type] = cgiEnvServerName!=value` or `region[serverSideCondition.type] = cgiEnvHttpHost=value` or `region[serverSideCondition.type] = cgiEnvHttpHost!=value` or `region[serverSideCondition.type] = item=value` or `region[serverSideCondition.type] = item!=value` or `region[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `region[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `region[serverSideCondition.type] = textIsContainedInValue` or `region[serverSideCondition.type] = textIsNotContainedInValue` or `region[serverSideCondition.type] = text=value` or `region[serverSideCondition.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `region[serverSideCondition.type] = item=value` or `region[serverSideCondition.type] = item!=value` or `region[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `region[serverSideCondition.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `region[serverSideCondition.type] = itemIsNull` or `region[serverSideCondition.type] = itemIsNotNull` or `region[serverSideCondition.type] = itemIsZero` or `region[serverSideCondition.type] = itemIsNotZero` or `region[serverSideCondition.type] = itemIsNullOrZero` or `region[serverSideCondition.type] = itemIsNotNullAndNotZero` or `region[serverSideCondition.type] = itemContainsNoSpaces` or `region[serverSideCondition.type] = itemIsNumeric` or `region[serverSideCondition.type] = itemIsNotNumeric` or `region[serverSideCondition.type] = itemIsAlphanumeric` or `region[serverSideCondition.type] = itemIsInColonDelimitedList` or `region[serverSideCondition.type] = itemIsNotInColonDelimitedList` or `region[serverSideCondition.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `region[serverSideCondition.type] = userPreference=value` or `region[serverSideCondition.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `region[serverSideCondition.type] = currentPage=page` or `region[serverSideCondition.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `region[serverSideCondition.type] = currentPageInList` or `region[serverSideCondition.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `region[serverSideCondition.type] = textIsContainedInItem` or `region[serverSideCondition.type] = textIsContainedInValue` or `region[serverSideCondition.type] = textIsNotContainedInValue` or `region[serverSideCondition.type] = text=value` or `region[serverSideCondition.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `region[serverSideCondition.type] = itemIsInColonDelimitedList` or `region[serverSideCondition.type] = itemIsNotInColonDelimitedList`;

### readOnly

- `type` — `<STRING>`; Select a condition type that must be met in order for this region to render page items as read-only. Not selecting a condition causes the page items to render normally. Note: If you want a page item in this region (for example a search field) to always render as an enterable page item, independent of how this condition evaluates, then you should set the read only condition of that page item to "Never" to overwrite the region setting.; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `region[readOnly.type] = rowsReturned` or `region[readOnly.type] = noRowsReturned`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `region[readOnly.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `region[readOnly.type] = expression` and `region[readOnly.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `region[readOnly.type] = expression` and `region[readOnly.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `region[readOnly.type] = expression` and `region[readOnly.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `region[readOnly.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `region[readOnly.type] = functionBody` and `region[readOnly.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `region[readOnly.type] = functionBody` and `region[readOnly.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `region[readOnly.type] = request=Value` or `region[readOnly.type] = request!=Value` or `region[readOnly.type] = requestIsContainedInValue` or `region[readOnly.type] = requestIsNotContainedInValue` or `region[readOnly.type] = currentLanguageIsContainedInValue` or `region[readOnly.type] = currentLanguageIsNotContainedInValue` or `region[readOnly.type] = currentLanguage!=value` or `region[readOnly.type] = currentLanguage=value` or `region[readOnly.type] = cgiEnvDadName=value` or `region[readOnly.type] = cgiEnvDadName!=value` or `region[readOnly.type] = cgiEnvServerName=value` or `region[readOnly.type] = cgiEnvServerName!=value` or `region[readOnly.type] = cgiEnvHttpHost=value` or `region[readOnly.type] = cgiEnvHttpHost!=value` or `region[readOnly.type] = item=value` or `region[readOnly.type] = item!=value` or `region[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `region[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `region[readOnly.type] = userPreference=value` or `region[readOnly.type] = userPreference!=value` or `region[readOnly.type] = textIsContainedInValue` or `region[readOnly.type] = textIsNotContainedInValue` or `region[readOnly.type] = text=value` or `region[readOnly.type] = text!=value`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `region[readOnly.type] = item=value` or `region[readOnly.type] = item!=value` or `region[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `region[readOnly.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `region[readOnly.type] = itemIsNull` or `region[readOnly.type] = itemIsNotNull` or `region[readOnly.type] = itemIsZero` or `region[readOnly.type] = itemIsNotZero` or `region[readOnly.type] = itemIsNullOrZero` or `region[readOnly.type] = itemIsNotNullAndNotZero` or `region[readOnly.type] = itemContainsNoSpaces` or `region[readOnly.type] = itemIsNumeric` or `region[readOnly.type] = itemIsNotNumeric` or `region[readOnly.type] = itemIsAlphanumeric` or `region[readOnly.type] = itemIsInColonDelimitedList` or `region[readOnly.type] = itemIsNotInColonDelimitedList` or `region[readOnly.type] = textIsContainedInItem`;
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `region[readOnly.type] = userPreference=value` or `region[readOnly.type] = userPreference!=value`;
- `page` — `<INTEGER>`; —; Yes; —; —; —; `region[readOnly.type] = currentPage=page` or `region[readOnly.type] = currentPage!=page`;
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `region[readOnly.type] = currentPageInList` or `region[readOnly.type] = currentPageNotInList`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `region[readOnly.type] = textIsContainedInItem` or `region[readOnly.type] = textIsContainedInValue` or `region[readOnly.type] = textIsNotContainedInValue` or `region[readOnly.type] = text=value` or `region[readOnly.type] = text!=value`;
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `region[readOnly.type] = itemIsInColonDelimitedList` or `region[readOnly.type] = itemIsNotInColonDelimitedList`;

### security

- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;

### serverCache

- `caching` — `<STRING>`; —; Yes; `false`; `<enum:[false:"Disabled", true:"Enabled", cacheByUser:"Cache By User", cacheBySession:"Cache By Session"]>`; —; ?;
- `cacheTimeout` — `<STRING>`; —; Yes; `6Hours`; `<enum:[10Seconds:"10 seconds", 1Minute:"1 minute", 10Minutes:"10 minutes", 30Minutes:"30 minutes", 1Hour:"1 hour", 2Hours:"2 hours", 3Hours:"3 hours", 4Hours:"4 hours", 6Hours:"6 hours", 12Hours:"12 hours", 1Day:"1 day", 2Days:"2 days", 3Days:"3 days", 4Days:"4 days", 1Week:"1 week", 2Weeks:"2 weeks", 4Weeks:"4 Weeks", 10Weeks:"10 Weeks", 1Year:"1 Year"]>`; —; `region[serverCache.caching] != false [explicit]`;
- `dependsOnItems` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000, textCase=UPPER; `region[serverCache.caching] != false [explicit]`;
- `type` — `<STRING>`; Select a condition type that must be met for the region to be cached.; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never; `region[serverCache.caching] != false [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `region[serverCache.caching] != false [explicit]` and (`region[serverCache.type] = rowsReturned` or `region[serverCache.type] = noRowsReturned`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `region[serverCache.caching] != false [explicit]` and `region[serverCache.type] = expression`;
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `region[serverCache.caching] != false [explicit]` and `region[serverCache.type] = expression` and `region[serverCache.language] = sql [explicit]`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `region[serverCache.caching] != false [explicit]` and `region[serverCache.type] = expression` and `region[serverCache.language] = plsql [explicit]`;
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `region[serverCache.caching] != false [explicit]` and `region[serverCache.type] = expression` and `region[serverCache.language] = javaScript-mle [explicit]`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `region[serverCache.caching] != false [explicit]` and `region[serverCache.type] = functionBody`;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `region[serverCache.caching] != false [explicit]` and `region[serverCache.type] = functionBody` and `region[serverCache.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `region[serverCache.caching] != false [explicit]` and `region[serverCache.type] = functionBody` and `region[serverCache.language] = javaScript-mle [explicit]`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `region[serverCache.caching] != false [explicit]` and (`region[serverCache.type] = request=Value` or `region[serverCache.type] = request!=Value` or `region[serverCache.type] = requestIsContainedInValue` or `region[serverCache.type] = requestIsNotContainedInValue` or `region[serverCache.type] = currentLanguageIsContainedInValue` or `region[serverCache.type] = currentLanguageIsNotContainedInValue` or `region[serverCache.type] = currentLanguage!=value` or `region[serverCache.type] = currentLanguage=value` or `region[serverCache.type] = cgiEnvDadName=value` or `region[serverCache.type] = cgiEnvDadName!=value` or `region[serverCache.type] = cgiEnvServerName=value` or `region[serverCache.type] = cgiEnvServerName!=value` or `region[serverCache.type] = cgiEnvHttpHost=value` or `region[serverCache.type] = cgiEnvHttpHost!=value` or `region[serverCache.type] = item=value` or `region[serverCache.type] = item!=value` or `region[serverCache.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `region[serverCache.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `region[serverCache.type] = userPreference=value` or `region[serverCache.type] = userPreference!=value` or `region[serverCache.type] = textIsContainedInValue` or `region[serverCache.type] = textIsNotContainedInValue` or `region[serverCache.type] = text=value` or `region[serverCache.type] = text!=value`);
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `region[serverCache.caching] != false [explicit]` and (`region[serverCache.type] = item=value` or `region[serverCache.type] = item!=value` or `region[serverCache.type] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `region[serverCache.type] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `region[serverCache.type] = itemIsNull` or `region[serverCache.type] = itemIsNotNull` or `region[serverCache.type] = itemIsZero` or `region[serverCache.type] = itemIsNotZero` or `region[serverCache.type] = itemIsNullOrZero` or `region[serverCache.type] = itemIsNotNullAndNotZero` or `region[serverCache.type] = itemContainsNoSpaces` or `region[serverCache.type] = itemIsNumeric` or `region[serverCache.type] = itemIsNotNumeric` or `region[serverCache.type] = itemIsAlphanumeric` or `region[serverCache.type] = itemIsInColonDelimitedList` or `region[serverCache.type] = itemIsNotInColonDelimitedList` or `region[serverCache.type] = textIsContainedInItem`);
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; `region[serverCache.caching] != false [explicit]` and (`region[serverCache.type] = userPreference=value` or `region[serverCache.type] = userPreference!=value`);
- `page` — `<INTEGER>`; —; Yes; —; —; —; `region[serverCache.caching] != false [explicit]` and (`region[serverCache.type] = currentPage=page` or `region[serverCache.type] = currentPage!=page`);
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; `region[serverCache.caching] != false [explicit]` and (`region[serverCache.type] = currentPageInList` or `region[serverCache.type] = currentPageNotInList`);
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `region[serverCache.caching] != false [explicit]` and (`region[serverCache.type] = textIsContainedInItem` or `region[serverCache.type] = textIsContainedInValue` or `region[serverCache.type] = textIsNotContainedInValue` or `region[serverCache.type] = text=value` or `region[serverCache.type] = text!=value`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `region[serverCache.caching] != false [explicit]` and (`region[serverCache.type] = itemIsInColonDelimitedList` or `region[serverCache.type] = itemIsNotInColonDelimitedList`);

### customization

- `customizable` — `<STRING>`; —; Yes; `false`; `<enum:[false:"Not Customizable By End Users", shownByDefault:"Customizable and Shown By Default", notShownByDefault:"Customizable and Not Shown By Default"]>`; —; —;
- `name` — `<STRING>`; —; No; —; —; maxLength=255; `region[customization.customizable] = shownByDefault [explicit]` or `region[customization.customizable] = notShownByDefault [explicit]`;

### config

- `buildOption` — `<@buildOption>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### genAI

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; `region[identification.type] satisfies: Configurable "AI Enabled"`;
- `agent` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; `region[identification.type] satisfies: Configurable "AI Enabled"` and `attributes[genAI.enabled] = true` or `?`;
- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; `region[identification.type] satisfies: Configurable "AI Enabled"` and `attributes[genAI.enabled] = true` and `attributes[genAI.agent] is absent` or `?`;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `region[identification.type] satisfies: Configurable "AI System Prompt"` and `region[identification.type] satisfies: Configurable "AI Enabled"` and `attributes[genAI.enabled] = true` and `attributes[genAI.agent] is absent` or `?`;
- `welcomeMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `region[identification.type] satisfies: Requires AI Chat Widget` and `region[identification.type] satisfies: Configurable "AI Enabled"` and `attributes[genAI.enabled] = true` and `attributes[genAI.agent] is absent` or `?`;

### rowSelection

- `type` — `<STRING>`; —; No; —; `<enum:[focusOnly:"Focus only", singleSelection:"Single Selection", multipleSelection:"Multiple Selection"]>`; —; `region[identification.type] satisfies: Has Row Selection Support` and `attributes[componentAppearance.display] = report`;
- `currentSelectionPageItem` — `<STRING>`; —; No; —; —; maxLength=255, textCase=UPPER; `region[identification.type] satisfies: Has Row Selection Support` and `attributes[componentAppearance.display] = report` and (`attributes[rowSelection.type] = singleSelection` or `attributes[rowSelection.type] = multipleSelection`);
- `selectAllPageItem` — `<STRING>`; —; No; —; —; maxLength=255, textCase=UPPER; `region[identification.type] satisfies: Has Row Selection Support` and `attributes[componentAppearance.display] = report` and `attributes[rowSelection.type] = multipleSelection`;

### reportLayout

- `numberOfRowsType` — `<STRING>`; —; Yes; `staticValue`; `<enum:[staticValue:"Static Value", itemValue:"Based on Item Value"]>`; —; `region[identification.type] satisfies: Has "Number of Fetched Rows" Attribute`;
- `numberOfRows` — `<INTEGER>`; —; Yes; `15`; —; —; `region[identification.type] satisfies: Has "Number of Fetched Rows" Attribute` and `attributes[reportLayout.numberOfRowsType] = staticValue [explicit]`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `region[identification.type] satisfies: Has "Number of Fetched Rows" Attribute` and `attributes[reportLayout.numberOfRowsType] = itemValue [explicit]`;

### entityTitle

- `singular` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[componentAppearance.display] = report`;
- `plural` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[componentAppearance.display] = report`;


## Properties excluded for this plug-in

Compiler-derived plug-in applicability rules exclude these property occurrences for the selected plug-in. Their remaining metadata and conditions are retained for reference, not authoring. A property with the same name may appear in the main section under a different applicable context.

### chart

- `type` — `<STRING>`; —; Yes; `bar`; `<enum:[area:"Area", bar:"Bar", boxPlot:"Box Plot", bubble:"Bubble", combination:"Combination", statusMeterGauge:"Status Meter Gauge", donut:"Donut", funnel:"Funnel", gantt:"Gantt", line:"Line", lineWithArea:"Line with Area", pie:"Pie", polar:"Polar", pyramid:"Pyramid", radar:"Radar", range:"Range", scatter:"Scatter", stock:"Stock"]>`; —; —;

### componentAppearance

- `layout` — `<STRING>`; —; Yes; `grid`; `<enum:[grid:"Grid", float:"Float", horizontal:"Horizontal (Row)"]>`; —; —;
- `gridColumns` — `<STRING>`; —; No; —; `<enum:[2:"2 Columns", 3:"3 Columns", 4:"4 Columns", 5:"5 Columns"]>`; —; `attributes[componentAppearance.layout] = grid [explicit]`;
- `listTemplate` — `<@listTemplate>`; —; Yes; —; `<enum:[@/badge-list, @/cards, @/links-list, @/media-list, @/menu-bar, @/menu-popup, @/navigation-bar, @/side-navigation-menu, @/tabs, @/top-navigation-mega-menu, @/top-navigation-menu, @/top-navigation-tabs, @/wizard-progress]>`; —; ?;
- `breadcrumbTemplate` — `<@breadcrumbTemplate>`; —; Yes; —; `<enum:[@/breadcrumb]>`; —; ?;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; —;
- `templateOptions` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; `attributes[componentAppearance.breadcrumbTemplate] is present` or `attributes[componentAppearance.listTemplate] is present` or `attributes[componentAppearance.templateType] = theme [explicit]` and `attributes[componentAppearance.template] is present`;
- `templateType` — `<STRING>`; —; Yes; `theme`; `<enum:[theme:"Theme", predefined:"Predefined"]>`; —; —;
- `template` — `<@classicReportTemplate>`; —; Yes; —; `<enum:[@/alerts, @/badge-list, @/cards, @/comments, @/content-row, @/contextual-info, @/media-list, @/search-results, @/standard, @/timeline, @/value-attribute-pairs-column, @/value-attribute-pairs-row]>`; —; `attributes[componentAppearance.templateType] = theme [explicit]`;
- `template` — `<STRING>`; —; Yes; `html`; `<enum:[html:"HTML (standard)", verticalReport:"Vertical Report", csv:"CSV", xml:"XML"]>`; —; `attributes[componentAppearance.templateType] = predefined [explicit]`;
- `cssClasses` — `<STRING>`; Enter additional space delimited CSS classes you want to add to your report. Your report template must include the #COMPONENT_CSS_CLASSES# substitution string.; No; —; —; acceptsArray, maxLength=255; `attributes[componentAppearance.templateType] = theme [explicit]`;
- `customAttributes` — `<STRING>`; The report template substitution string #REPORT_ATTRIBUTES# is replaced with this value.  The #REPORT_ATTRIBUTES# substitution string is only replaced in the before rows attribute of the report template.; No; —; —; maxLength=2000; —;
- `showNullValuesAs` — `<STRING>`; —; No; —; —; maxLength=255; —;

### link

- `linkColumn` — `<STRING>`; —; Yes; `exclude`; `<enum:[singleRowView:"Link to Single Row View", customTarget:"Link to Custom Target", exclude:"Exclude Link Column"]>`; —; —;
- `uniquelyIdentifyRowsBy` — `<STRING>`; —; Yes; `rowid`; `<enum:[rowid:"ROWID", uniqueColumn:"Unique Column"]>`; —; `attributes[link.linkColumn] = singleRowView [explicit]`;
- `uniqueColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[link.linkColumn] = singleRowView [explicit]` and `attributes[link.uniquelyIdentifyRowsBy] = uniqueColumn [explicit]`;
- `target` — `<COMPLEX>`; —; Yes; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; `attributes[link.linkColumn] = customTarget [explicit]`;
- `linkIcon` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`;
- `linkAttributes` — `<STRING>`; —; No; —; —; maxLength=4000; `attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`;
- `authorizationScheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`;
- `conditionType` — `<STRING>`; —; No; —; `<enum:[always, rowsReturned, noRowsReturned, expression, functionBody, request=Value, request!=Value, requestIsContainedInValue, requestIsNotContainedInValue, item=value, item!=value, itemIsNull, itemIsNotNull, itemIsZero, itemIsNotZero, itemIsNullOrZero, itemIsNotNullAndNotZero, itemContainsNoSpaces, itemIsNumeric, itemIsNotNumeric, itemIsAlphanumeric, itemIsInColonDelimitedList, itemIsNotInColonDelimitedList, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, userPreference=value, userPreference!=value, currentPage=page, currentPage!=page, currentPageInList, currentPageNotInList, currentPage=pageSubmitted, currentPage!=pageSubmitted, currentPageIsInPrinterFriendlyMode, currentPageIsNotInPrinterFriendlyMode, pageRegionIsReadOnly, pageRegionIsNotReadOnly, userIsAuthenticated, userIsPublicUser, inlineValidationErrorsDisplayed, inlineValidationErrorsNotDisplayed, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, currentLanguage=value, currentLanguage!=value, currentLanguageIsContainedInValue, currentLanguageIsNotContainedInValue, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value, never]>`; deprecatedValues=always, textIsContainedInItem, text=value, text!=value, textIsContainedInValue, textIsNotContainedInValue, currentPage=pageSubmitted, currentPage!=pageSubmitted, sqlReportsOkToShowForwardButton, sqlReportsOkToShowBackButton, clientBrowserIsMozilla, clientBrowserIsIE7higher, clientBrowserIsXhtmlCssCapable, clientBrowserIsOther, cgiEnvDadName=value, cgiEnvDadName!=value, cgiEnvServerName=value, cgiEnvServerName!=value, cgiEnvHttpHost=value, cgiEnvHttpHost!=value; `attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`) and (`attributes[link.conditionType] = rowsReturned` or `attributes[link.conditionType] = noRowsReturned`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[sql:"SQL", plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `attributes[link.conditionType] = expression` and (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`);
- `sqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `attributes[link.conditionType] = expression` and `attributes[link.language] = sql [explicit]` and (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`);
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `attributes[link.conditionType] = expression` and `attributes[link.language] = plsql [explicit]` and (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`);
- `javaScriptExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `attributes[link.conditionType] = expression` and `attributes[link.language] = javaScript-mle [explicit]` and (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`);
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; `attributes[link.conditionType] = functionBody` and (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`);
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `attributes[link.conditionType] = functionBody` and `attributes[link.language] = plsql [explicit]` and (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`);
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript, maxLength=4000; `attributes[link.conditionType] = functionBody` and `attributes[link.language] = javaScript-mle [explicit]` and (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`);
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`) and (`attributes[link.conditionType] = request=Value` or `attributes[link.conditionType] = request!=Value` or `attributes[link.conditionType] = requestIsContainedInValue` or `attributes[link.conditionType] = requestIsNotContainedInValue` or `attributes[link.conditionType] = currentLanguageIsContainedInValue` or `attributes[link.conditionType] = currentLanguageIsNotContainedInValue` or `attributes[link.conditionType] = currentLanguage!=value` or `attributes[link.conditionType] = currentLanguage=value` or `attributes[link.conditionType] = cgiEnvDadName=value` or `attributes[link.conditionType] = cgiEnvDadName!=value` or `attributes[link.conditionType] = cgiEnvServerName=value` or `attributes[link.conditionType] = cgiEnvServerName!=value` or `attributes[link.conditionType] = cgiEnvHttpHost=value` or `attributes[link.conditionType] = cgiEnvHttpHost!=value` or `attributes[link.conditionType] = item=value` or `attributes[link.conditionType] = item!=value` or `attributes[link.conditionType] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `attributes[link.conditionType] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `attributes[link.conditionType] = userPreference=value` or `attributes[link.conditionType] = userPreference!=value` or `attributes[link.conditionType] = textIsContainedInValue` or `attributes[link.conditionType] = textIsNotContainedInValue` or `attributes[link.conditionType] = text=value` or `attributes[link.conditionType] = text!=value`);
- `item` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`) and (`attributes[link.conditionType] = item=value` or `attributes[link.conditionType] = item!=value` or `attributes[link.conditionType] = VALUE_OF_ITEM_IN_COND_1_EQ_COND_2` or `attributes[link.conditionType] = VALUE_OF_ITEM_IN_COND_1_NOT_EQ_COND_2` or `attributes[link.conditionType] = itemIsNull` or `attributes[link.conditionType] = itemIsNotNull` or `attributes[link.conditionType] = itemIsZero` or `attributes[link.conditionType] = itemIsNotZero` or `attributes[link.conditionType] = itemIsNullOrZero` or `attributes[link.conditionType] = itemIsNotNullAndNotZero` or `attributes[link.conditionType] = itemContainsNoSpaces` or `attributes[link.conditionType] = itemIsNumeric` or `attributes[link.conditionType] = itemIsNotNumeric` or `attributes[link.conditionType] = itemIsAlphanumeric` or `attributes[link.conditionType] = itemIsInColonDelimitedList` or `attributes[link.conditionType] = itemIsNotInColonDelimitedList` or `attributes[link.conditionType] = textIsContainedInItem`);
- `preference` — `<STRING>`; —; Yes; —; —; maxLength=4000, textCase=UPPER; (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`) and (`attributes[link.conditionType] = userPreference=value` or `attributes[link.conditionType] = userPreference!=value`);
- `page` — `<INTEGER>`; —; Yes; —; —; —; (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`) and (`attributes[link.conditionType] = currentPage=page` or `attributes[link.conditionType] = currentPage!=page`);
- `pages` — `<INTEGER>`; —; Yes; —; —; acceptsArray; (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`) and (`attributes[link.conditionType] = currentPageInList` or `attributes[link.conditionType] = currentPageNotInList`);
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`) and (`attributes[link.conditionType] = textIsContainedInItem` or `attributes[link.conditionType] = textIsContainedInValue` or `attributes[link.conditionType] = textIsNotContainedInValue` or `attributes[link.conditionType] = text=value` or `attributes[link.conditionType] = text!=value`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; (`attributes[link.linkColumn] = singleRowView [explicit]` or `attributes[link.linkColumn] = customTarget [explicit]`) and (`attributes[link.conditionType] = itemIsInColonDelimitedList` or `attributes[link.conditionType] = itemIsNotInColonDelimitedList`);

### map

- `background` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", builtIn:"Built-In", sharedComponent:"Shared Component"]>`; —; —;
- `standard` — `<STRING>`; —; Yes; `openstreetmapPositron`; `<enum:[openstreetmapPositron:"OpenStreetMap Positron", openstreetmapDark:"OpenStreetMap Dark", openstreetmapBright:"OpenStreetMap Bright", oracleWorldMap:"Oracle World Map", oracleBiWorldMap:"Oracle BI World Map"]>`; —; `attributes[map.background] = builtIn [explicit]`;
- `darkMode` — `<STRING>`; —; No; —; `<enum:[openstreetmapDark:"OpenStreetMap Dark", openstreetmapPositron:"OpenStreetMap Positron", openstreetmapBright:"OpenStreetMap Bright", oracleWorldMap:"Oracle World Map", oracleBiWorldMap:"Oracle BI World Map"]>`; —; `attributes[map.background] = builtIn [explicit]`;
- `standard` — `<@mapBackground>`; —; Yes; —; —; lovType=COMPONENT; `attributes[map.background] = sharedComponent [explicit]`;
- `darkMode` — `<@mapBackground>`; —; No; —; —; lovType=COMPONENT; `attributes[map.background] = sharedComponent [explicit]`;
- `height` — `<NUMBER>`; —; Yes; `640`; —; —; —;

### output

- `layout` — `<@reportLayout>`; —; No; —; —; lovType=COMPONENT; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `linkText` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[printing.enabled] = true [explicit]`;
- `format` — `<STRING>`; —; No; —; `<enum:[pdf:"PDF", word:"Word", excel:"Excel", html:"HTML", xml:"XML"]>`; —; `attributes[printing.enabled] = true [explicit]`;
- `viewFileAs` — `<STRING>`; —; Yes; `attachment`; `<enum:[attachment:"Attachment", inline:"Inline"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `formatItem` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `attributes[printing.enabled] = true [explicit]` and `printAttributes[output.format] is absent`;
- `fileName` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[printing.enabled] = true [explicit]`;

### reportLayout

- `numberOfRowsType` — `<STRING>`; —; Yes; `staticValue`; `<enum:[staticValue:"Static Value", itemValue:"Based on Item Value"]>`; —; —;
- `numberOfRows` — `<INTEGER>`; —; Yes; `15`; —; —; `attributes[reportLayout.numberOfRowsType] = staticValue [explicit]`;
- `item` — `<STRING>`; —; Yes; —; —; maxLength=255, textCase=UPPER; `attributes[reportLayout.numberOfRowsType] = itemValue [explicit]`;

### title

- `title` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `advancedFormatting` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `column` — `<STRING>`; —; No; —; —; —; `attributes[title.advancedFormatting] = false [explicit]`;
- `htmlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[title.advancedFormatting] = true [explicit]`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `attributes[title.advancedFormatting] = false [explicit]`;

### chartAppearance

- `orientation` — `<STRING>`; —; Yes; `vertical`; `<enum:[vertical:"Vertical", horizontal:"Horizontal"]>`; —; `attributes[chart.type] = area [explicit]` or `attributes[chart.type] = bar [explicit]` or `attributes[chart.type] = combination [explicit]` or `attributes[chart.type] = funnel [explicit]` or `attributes[chart.type] = line [explicit]` or `attributes[chart.type] = lineWithArea [explicit]` or `attributes[chart.type] = boxPlot [explicit]` or `attributes[chart.type] = range [explicit]`;
- `stack` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[chart.type] = area [explicit]` or `attributes[chart.type] = bar [explicit]` or `attributes[chart.type] = line [explicit]` or `attributes[chart.type] = lineWithArea [explicit]` or `attributes[chart.type] = combination [explicit]` or `attributes[chart.type] = polar [explicit]` or `attributes[chart.type] = radar [explicit]`;
- `stackLabel` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[chart.type] = bar [explicit]` and `attributes[chartAppearance.stack] = true [explicit]`;
- `fontFamily` — `<STRING>`; —; No; —; `<enum:[arial:"Arial", arialBlack:"Arial Black", bookman:"Bookman", comicSansMs:"Comic Sans MS", courier:"Courier", courierNew:"Courier New", garamond:"Garamond", georgia:"Georgia", helvetica:"Helvetica", impact:"Impact", palatino:"Palatino", times:"Times", timesNewRoman:"Times New Roman", trebuchetMs:"Trebuchet MS", verdana:"Verdana"]>`; —; `attributes[chart.type] = bar [explicit]` and `attributes[chartAppearance.stack] = true [explicit]` and `attributes[chartAppearance.stackLabel] = true [explicit]`;
- `fontStyle` — `<STRING>`; —; No; —; `<enum:[normal:"Normal", italic:"Italic", oblique:"Oblique"]>`; —; `attributes[chart.type] = bar [explicit]` and `attributes[chartAppearance.stack] = true [explicit]` and `attributes[chartAppearance.stackLabel] = true [explicit]`;
- `fontSize` — `<STRING>`; —; No; —; `<enum:[8:"8", 10:"10", 12:"12", 14:"14", 16:"16", 18:"18", 20:"20", 22:"22"]>`; —; `attributes[chart.type] = bar [explicit]` and `attributes[chartAppearance.stack] = true [explicit]` and `attributes[chartAppearance.stackLabel] = true [explicit]`;
- `fontColor` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[chart.type] = bar [explicit]` and `attributes[chartAppearance.stack] = true [explicit]` and `attributes[chartAppearance.stackLabel] = true [explicit]`;

### page

- `size` — `<STRING>`; —; Yes; `letter`; `<enum:[letter:"Letter", legal:"Legal", tabloid:"Tabloid", a4:"A4", a3:"A3", custom:"Custom"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `orientation` — `<STRING>`; —; Yes; `landscape`; `<enum:[portrait:"Portrait", landscape:"Landscape"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `units` — `<STRING>`; —; Yes; `inches`; `<enum:[inches:"Inches", millimeters:"Millimeters", centimeters:"Centimeters", points:"Points"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `width` — `<NUMBER>`; —; Yes; `11`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `height` — `<NUMBER>`; —; Yes; `8.5`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `borderWidth` — `<NUMBER>`; —; No; —; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `borderColor` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;

### card

- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; —;
- `primaryKeyColumn1` — `<STRING>`; —; No; —; —; —; `attributes[iconAndBadge.iconSource] != imageBlobColumn` and `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] != blobColumn` or `?`;
- `primaryKeyColumn2` — `<STRING>`; —; No; —; —; —; `attributes[card.primaryKeyColumn1] is present` and (`attributes[iconAndBadge.iconSource] != imageBlobColumn` and `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] != blobColumn` or `attributes[iconAndBadge.iconSource] = imageBlobColumn` or `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] = blobColumn`) or `?`;
- `primaryKeyColumn1` — `<STRING>`; —; Yes; —; —; —; `attributes[iconAndBadge.iconSource] = imageBlobColumn` or `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] = blobColumn`;

### source

- `sqlQuery` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql, requiredWhen=region[identification.type] requires feature SOURCE_SQL; `region[identification.type] satisfies: Region Source is SQL Query`;
- `plsqlCode` — `<STRING>`; Enter the PL/SQL code to generate the HTML output.; No; —; —; multiline, fenceLanguage=plsql, requiredWhen=region[identification.type] requires feature SOURCE_PLSQL; `region[identification.type] satisfies: Region Source is PL/SQL Code`;
- `plsqlFunctionBody` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql, requiredWhen=region[identification.type] requires feature SOURCE_PLSQL_FUNCTION; `region[identification.type] satisfies: Region Source is PL/SQL Function Body`;
- `htmlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, requiredWhen=region[identification.type] requires feature SOURCE_HTML; `region[identification.type] satisfies: Region Source is HTML`;
- `text` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, requiredWhen=region[identification.type] requires feature SOURCE_PLAIN; `region[identification.type] satisfies: Region Source is Plain Text`;
- `language` — `<STRING>`; —; Yes; `plsql`; `<enum:[plsql:"PL/SQL", javaScript-mle:"JavaScript (MLE)"]>`; —; ?;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql; `region[source.language] = plsql [explicit]`;
- `javaScriptFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=javascript-mle or javascript; `region[source.language] = javaScript-mle [explicit]`;
- `list` — `<@list>`; —; Yes; —; —; lovType=COMPONENT; ?;
- `breadcrumb` — `<@breadcrumb>`; —; Yes; —; —; lovType=COMPONENT; ?;
- `filteredRegion` — `<@region>`; —; Yes; —; —; lovType=COMPONENT; ?;
- `useGenericColumnNames` — `<BOOLEAN>`; —; Yes; `false`; —; —; `region[identification.type] = interactiveGrid` and `region[source.type] = functionBody [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);
- `genericColumnCount` — `<INTEGER>`; —; Yes; —; —; —; `region[identification.type] = interactiveGrid` and `region[source.type] = functionBody [explicit]` and `region[source.useGenericColumnNames] = true [explicit]` and (`region[source.location] = localDatabase [explicit]` or `region[source.location] = restEnabledSql [explicit]`);

### controls

- `navigationBar` — `<STRING>`; —; Yes; `zoomAndCompass`; `<enum:[none:"None", zoomOnly:"Zoom Only", zoomAndCompass:"Zoom and Compass"]>`; —; —;
- `navigationBarPosition` — `<STRING>`; —; Yes; `end`; `<enum:[start:"Start", end:"End"]>`; —; `attributes[controls.navigationBar] != none [explicit]`;
- `options` — `<STRING>`; —; No; —; `<enum:[mousewheelZoom:"Mousewheel Zoom", rectangleZoom:"Rectangle Zoom", scaleBar:"Scale Bar", overviewMap:"Overview Map", infiniteMap:"Infinite Map", getBrowserLocation:"Get Browser Location", circleTool:"Circle Tool", distanceTool:"Distance Tool"]>`; acceptsArray; —;

### chartLayout

- `maxWidth` — `<INTEGER>`; —; No; —; —; —; —;
- `height` — `<INTEGER>`; —; No; —; —; —; —;

### initialPositionAndZoom

- `getPositionFromBrowser` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[controls.options] = getBrowserLocation`;
- `type` — `<STRING>`; —; Yes; `basedOnSpatialResults`; `<enum:[staticValues:"Static Values", sqlQuery:"SQL Query", basedOnSpatialResults:"Based on Spatial Results"]>`; —; —;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql; `attributes[initialPositionAndZoom.type] = sqlQuery [explicit]`;
- `geometryColumnDataType` — `<STRING>`; —; Yes; —; `<enum:[sdoGeometry:"SDO_GEOMETRY", geojson:"GeoJSON", longitudeLatitude:"Longitude/Latitude"]>`; —; `attributes[initialPositionAndZoom.type] = sqlQuery [explicit]`;
- `initialLongitudeColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[initialPositionAndZoom.type] = sqlQuery [explicit]` and `attributes[initialPositionAndZoom.geometryColumnDataType] = longitudeLatitude`;
- `initialLatitudeColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[initialPositionAndZoom.type] = sqlQuery [explicit]` and `attributes[initialPositionAndZoom.geometryColumnDataType] = longitudeLatitude`;
- `geometryColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[initialPositionAndZoom.type] = sqlQuery [explicit]` and `attributes[initialPositionAndZoom.geometryColumnDataType] = sdoGeometry`;
- `geojsonColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[initialPositionAndZoom.type] = sqlQuery [explicit]` and `attributes[initialPositionAndZoom.geometryColumnDataType] = geojson`;
- `initialZoomlevelColumn` — `<STRING>`; —; No; —; —; —; `attributes[initialPositionAndZoom.type] = sqlQuery [explicit]`;
- `longitude` — `<STRING>`; —; Yes; —; —; —; `attributes[initialPositionAndZoom.type] = staticValues [explicit]`;
- `latitude` — `<STRING>`; —; Yes; —; —; —; `attributes[initialPositionAndZoom.type] = staticValues [explicit]`;
- `zoomLevel` — `<STRING>`; —; No; —; —; —; `attributes[initialPositionAndZoom.type] = staticValues [explicit]` or `attributes[initialPositionAndZoom.type] = basedOnSpatialResults [explicit]`;

### pageHeader

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontWeight` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontSize` — `<INTEGER>`; —; Yes; `12`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `alignment` — `<STRING>`; —; Yes; `center`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `pageHeaderText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;

### pagination

- `type` — `<STRING>`; —; No; —; `<enum:[rowRangesXToYNoPagination:"Row Ranges X to Y (no pagination)", rowRangesXToYOfZNoPagination:"Row Ranges X to Y of Z (no pagination)", rowRangesXToYOfZWithPagination:"Row Ranges X to Y of Z (with pagination)", setPaginationLinks:"Row Ranges 1-15 16-30  (with set pagination)", setPaginationSelectList:"Row Ranges 1-15 16-30 in select list (with pagination)", setPaginationSearchEngine:"Search Engine 1,2,3,4 (set based pagination)", externalPaginationButtons:"Use Externally Created Pagination Buttons", nextAndPreviousLinks:"Row Ranges X to Y (with next and previous links)"]>`; —; —;
- `displayPosition` — `<STRING>`; —; Yes; `bottomRight`; `<enum:[bottomLeft:"Bottom - Left", bottomRight:"Bottom - Right", topLeft:"Top - Left", topRight:"Top - Right", topAndBottomLeft:"Top and Bottom - Left", topAndBottomRight:"Top and Bottom - Right"]>`; —; `attributes[pagination.type] is present`;
- `partialPageRefresh` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `type` — `<STRING>`; —; No; —; `<enum:[rowRangesXToYOfZ:"Row Ranges X to Y of Z", rowRangesXToY:"Row Ranges X to Y"]>`; —; —;
- `maxRowsToDisplay` — `<STRING>`; —; No; —; —; —; —;
- `type` — `<STRING>`; —; Yes; `scroll`; `<enum:[page:"Page", scroll:"Scroll"]>`; —; —;
- `showTotalCount` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `cardsPerPage` — `<INTEGER>`; —; Yes; `15`; —; —; `attributes[pagination.type] = page [explicit]`;

### gauge

- `orientation` — `<STRING>`; —; Yes; `circular`; `<enum:[circular:"Circular", horizontal:"Horizontal", vertical:"Vertical"]>`; —; `attributes[chart.type] = statusMeterGauge [explicit]`;
- `showPlotArea` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[chart.type] = statusMeterGauge [explicit]`;
- `indicatorSize` — `<NUMBER>`; —; Yes; `1`; —; —; `attributes[chart.type] = statusMeterGauge [explicit]`;
- `innerRadius` — `<NUMBER>`; —; Yes; `0.7`; —; —; `attributes[chart.type] = statusMeterGauge [explicit]` and `attributes[gauge.orientation] = circular [explicit]`;
- `startAngle` — `<NUMBER>`; —; Yes; `90`; —; —; `attributes[chart.type] = statusMeterGauge [explicit]` and `attributes[gauge.orientation] = circular [explicit]`;
- `angleExtent` — `<NUMBER>`; —; Yes; `360`; —; —; `attributes[chart.type] = statusMeterGauge [explicit]` and `attributes[gauge.orientation] = circular [explicit]`;

### performance

- `lazyLoading` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[pagination.partialPageRefresh] = true [explicit]`;
- `maxRowsToProcess` — `<INTEGER>`; —; No; —; —; —; —;
- `lazyLoading` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `maxRowsToProcess` — `<INTEGER>`; —; No; —; —; —; `attributes[pagination.maxRowsToDisplay] is absent`;
- `lazyLoading` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `lazyLoading` — `<BOOLEAN>`; Specify whether to load the region independently of the data for the region.         When lazy loading is specified, the page is rendered immediately, showing an empty region, until the data is loaded.         Generally, the page is not displayed until all of the page is loaded and ready to be rendered.         Therefore, if it takes 5 seconds to load all of the data for a region, without lazy loading, the end user would have to wait 5 seconds before the page started to render.         Note - Lazy Loading should only be utilized on data sets that take significant time to load, as this adds unnecessary processing overhead on the database for regions that load quickly.; Yes; `false`; —; —; —;

### columnHeadings

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontWeight` — `<STRING>`; —; Yes; `bold`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontSize` — `<INTEGER>`; —; Yes; `10`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `backgroundColor` — `<STRING>`; —; Yes; `#EEEEEE`; —; maxLength=255; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;

### messages

- `whenNoDataFound` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `whenMoreDataFound` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `whenMoreDataFound` — `<STRING>`; Enter the message to display when the number of rows returned by the query exceeds the Maximum Rows to Process value, or when the number of rows                                 remaining after report settings are applied exceeds the Maximum Rows to Display value.                                 Please note this message can only be shown in case of the Maximum Rows to Display if the pagination size is set to All.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `noDataFoundIcon` — `<STRING>`; —; No; —; —; maxLength=4000; `attributes[messages.whenNoDataFound] is present`;
- `whenNoDataFound` — `<STRING>`; Enter a text message to display if the chart query does not return any rows. When left empty, Oracle JET will automatically use the default message "No data to display".; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### subtitle

- `advancedFormatting` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `column` — `<STRING>`; —; No; —; —; —; `attributes[subtitle.advancedFormatting] = false [explicit]`;
- `htmlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[subtitle.advancedFormatting] = true [explicit]`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `attributes[subtitle.advancedFormatting] = false [explicit]`;

### breakFormatting

- `reportSumLabel` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `breakColumns` — `<STRING>`; —; No; —; `<enum:[col1:"First Column", cols1-2:"First and Second Columns", cols1-3:"First, Second and Third Column"]>`; —; —;
- `style` — `<STRING>`; —; Yes; `default`; `<enum:[repeatHeadings:"Repeat Headings on Break", default:"Default Break Formatting"]>`; —; `attributes[breakFormatting.breakColumns] is present`;
- `repeatHeadingFormat` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[breakFormatting.breakColumns] is present` and `attributes[breakFormatting.style] = repeatHeadings [explicit]`;
- `reportBreakFormat` — `<STRING>`; —; No; —; —; maxLength=2000; `attributes[breakFormatting.breakColumns] is present`;
- `beforeRow` — `<STRING>`; —; No; —; —; maxLength=2000; `attributes[breakFormatting.breakColumns] is present`;
- `columnBreakFormat` — `<STRING>`; —; No; —; —; maxLength=2000; `attributes[breakFormatting.breakColumns] is present`;
- `afterRow` — `<STRING>`; —; No; —; —; maxLength=2000; `attributes[breakFormatting.breakColumns] is present`;

### dataCursor

- `cursor` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", true:"Yes", false:"No"]>`; —; `attributes[chart.type] != polar` and `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != gantt`;
- `behavior` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", smooth:"Smooth", snap:"Snap"]>`; —; `attributes[chart.type] != polar` and `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != gantt` and (`attributes[dataCursor.cursor] = auto [explicit]` or `attributes[dataCursor.cursor] = true [explicit]`);
- `dimOnHover` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[chart.type] != gantt` and `attributes[chart.type] != statusMeterGauge`;

### body

- `advancedFormatting` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `column` — `<STRING>`; —; No; —; —; —; `attributes[body.advancedFormatting] = false [explicit]`;
- `htmlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[body.advancedFormatting] = true [explicit]`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `attributes[body.advancedFormatting] = false [explicit]`;

### columns

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontWeight` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontSize` — `<INTEGER>`; —; Yes; `10`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `backgroundColor` — `<STRING>`; —; Yes; `#FFFFFF`; —; maxLength=255; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `widthUnits` — `<STRING>`; —; Yes; `percent`; `<enum:[percent:"Percent", point:"Point"]>`; —; `attributes[printing.enabled] = true [explicit]`;

### multiSeriesChartData

- `fillGapsInChartData` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != funnel` and `attributes[chart.type] != pyramid` and `attributes[chart.type] != scatter` and `attributes[chart.type] != pie` and `attributes[chart.type] != donut`;
- `sortOrder` — `<STRING>`; —; Yes; `labelAsc`; `<enum:[valueAsc:"Value - Ascending", valueDesc:"Value - Descending", labelAsc:"Label - Ascending", labelDesc:"Label - Descending"]>`; —; `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != funnel` and `attributes[chart.type] != pyramid` and `attributes[chart.type] != scatter` and `attributes[chart.type] != pie` and `attributes[chart.type] != donut` and `attributes[multiSeriesChartData.fillGapsInChartData] = true [explicit]`;
- `renderGapAsZero` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != funnel` and `attributes[chart.type] != pyramid` and `attributes[chart.type] != scatter` and `attributes[chart.type] != pie` and `attributes[chart.type] != donut` and `attributes[multiSeriesChartData.fillGapsInChartData] = true [explicit]` and (`attributes[chart.type] = line [explicit]` or `attributes[chart.type] = lineWithArea [explicit]` or `attributes[chart.type] = area [explicit]` or `attributes[chart.type] = scatter [explicit]` or `attributes[chart.type] = bar [explicit]` or `attributes[chart.type] = combination [explicit]`);

### boundingBox

- `type` — `<STRING>`; —; No; —; `<enum:[staticValues:"Static Values", sqlQuery:"SQL Query"]>`; —; `attributes[controls.options] != infiniteMap`;
- `sqlQuery` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=sql, maxLength=4000; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = sqlQuery`;
- `geometryColumnDataType` — `<STRING>`; —; Yes; `sdoGeometry`; `<enum:[sdoGeometry:"SDO_GEOMETRY", longitudeLatitude:"Longitude/Latitude"]>`; —; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = sqlQuery`;
- `minLongitude` — `<STRING>`; —; Yes; —; —; —; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = sqlQuery` and `attributes[boundingBox.geometryColumnDataType] = longitudeLatitude [explicit]`;
- `minLatitude` — `<STRING>`; —; Yes; —; —; —; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = sqlQuery` and `attributes[boundingBox.geometryColumnDataType] = longitudeLatitude [explicit]`;
- `maxLongitude` — `<STRING>`; —; Yes; —; —; —; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = sqlQuery` and `attributes[boundingBox.geometryColumnDataType] = longitudeLatitude [explicit]`;
- `maxLatitude` — `<STRING>`; —; Yes; —; —; —; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = sqlQuery` and `attributes[boundingBox.geometryColumnDataType] = longitudeLatitude [explicit]`;
- `geometryColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = sqlQuery` and `attributes[boundingBox.geometryColumnDataType] = sdoGeometry [explicit]`;
- `minLongitude` — `<STRING>`; —; Yes; —; —; maxLength=128; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = staticValues`;
- `minLatitude` — `<STRING>`; —; Yes; —; —; maxLength=128; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = staticValues`;
- `maxLongitude` — `<STRING>`; —; Yes; —; —; maxLength=128; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = staticValues`;
- `maxLatitude` — `<STRING>`; —; Yes; —; —; maxLength=128; `attributes[controls.options] != infiniteMap` and `attributes[boundingBox.type] = staticValues`;
- `currentBoundsItem` — `<STRING>`; —; No; —; —; textCase=UPPER; —;

### secondaryBody

- `advancedFormatting` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `column` — `<STRING>`; —; No; —; —; —; `attributes[secondaryBody.advancedFormatting] = false [explicit]`;
- `htmlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[secondaryBody.advancedFormatting] = true [explicit]`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `attributes[secondaryBody.advancedFormatting] = false [explicit]`;

### settings

- `timeAxisType` — `<STRING>`; —; No; —; `<enum:[auto:"Automatic", disabled:"Disabled", enabled:"Enabled", mixedFrequency:"Mixed Frequency", skipGaps:"Skip Gaps"]>`; —; `attributes[chart.type] = area [explicit]` or `attributes[chart.type] = bar [explicit]` or `attributes[chart.type] = line [explicit]` or `attributes[chart.type] = lineWithArea [explicit]` or `attributes[chart.type] = stock [explicit]` or `attributes[chart.type] = boxPlot [explicit]` or `attributes[chart.type] = combination [explicit]`;
- `zoomAndScroll` — `<STRING>`; Specify the zoom and scroll behavior of the chart. Live behavior means that the chart will be updated continuously as it is being manipulated,         while Delayed means that the update will wait until the zoom/scroll action is done. While Live zoom and scroll provides the best end user experience, no guarantees are made         about the rendering performance or usability for large data sets or slow client environments. If performance is an issue, Delayed zoom and scroll should be used instead.; Yes; `false`; `<enum:[false:"No", delayed:"Delayed", delayedScrollOnly:"Delayed Scroll Only", live:"Live", liveScrollOnly:"Live Scroll Only"]>`; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != pie` and `attributes[chart.type] != donut` and `attributes[chart.type] != gantt`;
- `zoomDirection` — `<STRING>`; —; Yes; `bothAxes`; `<enum:[bothAxes:"Both Axes", xAxis:"X-Axis", yAxis:"Y-Axis"]>`; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != pie` and `attributes[chart.type] != donut` and `attributes[chart.type] != gantt` and `attributes[settings.zoomAndScroll] != false [explicit]` and (`attributes[chart.type] = bubble [explicit]` or `attributes[chart.type] = scatter [explicit]`);
- `initialZooming` — `<STRING>`; —; Yes; `none`; `<enum:[first:"First", last:"Last", none:"None"]>`; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != pie` and `attributes[chart.type] != donut` and `attributes[chart.type] != gantt` and `attributes[settings.zoomAndScroll] != false [explicit]` and (`attributes[chart.type] = bar [explicit]` or `attributes[chart.type] = line [explicit]` or `attributes[chart.type] = area [explicit]` or `attributes[chart.type] = lineWithArea [explicit]` or `attributes[chart.type] = combination [explicit]` or `attributes[chart.type] = stock [explicit]`);
- `showHorizontalGrid` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", true:"Yes", false:"No"]>`; —; `attributes[chart.type] = gantt [explicit]`;
- `showVerticalGrid` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", true:"Yes", false:"No"]>`; —; `attributes[chart.type] = gantt [explicit]`;
- `showRowAxis` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[chart.type] = gantt [explicit]`;
- `axisPosition` — `<STRING>`; —; Yes; `top`; `<enum:[top:"Top", bottom:"Bottom"]>`; —; `attributes[chart.type] = gantt [explicit]`;
- `pieSelectionEffect` — `<STRING>`; —; Yes; `highlight`; `<enum:[explode:"Explode", highlightAndExplode:"Highlight And Explode", highlight:"Highlight"]>`; —; `attributes[chart.type] = pie [explicit]` or `attributes[chart.type] = donut [explicit]`;
- `renderAs` — `<STRING>`; —; Yes; `candlestick`; `<enum:[area:"Area", bar:"Bar", candlestick:"Candlestick", line:"Line", lineWithArea:"Line with Area"]>`; —; `attributes[chart.type] = stock [explicit]`;

### componentAdvanced

- `stripHtml` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `sortNulls` — `<STRING>`; —; Yes; `last`; `<enum:[first:"First", last:"Last"]>`; —; —;
- `customSvgStyles` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; —;
- `initJavaScriptFunction` — `<STRING>`; Enter a JavaScript function that takes an options object, modifies the object, and returns it. This allows advanced customization of the region during initialization. See the tableModelView widget JavaScript API documentation for the available options.  Additional options defined by the cards region:    modelOptions Options object passed to apex.model.create. ; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; —;
- `initJavaScriptFunction` — `<STRING>`; Enter a JavaScript function that takes a configuration object for the chart, modifies the object, and returns it. This allows advanced customization of the chart appearance, features, and behavior.; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; —;
- `regionAlias` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `reportIdItem` — `<STRING>`; —; No; —; —; maxLength=255, textCase=UPPER; —;
- `oracleTextIndexColumn` — `<STRING>`; —; No; —; —; —; —;
- `emailFromAddress` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `maxRowsPerPageInSelector` — `<STRING>`; —; No; —; —; maxLength=4000; `attributes[searchBar.includeSearchBar] = true [explicit]` and (`attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.rowsPerPage] = true [explicit]` or `attributes[searchBar.rowsPerPageSelector] = true [explicit]`);

### pageFooter

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontWeight` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontSize` — `<INTEGER>`; —; Yes; `12`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `alignment` — `<STRING>`; —; Yes; `center`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `pageFooterText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;

### singleRowView

- `excludeNullValues` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[link.linkColumn] = singleRowView [explicit]`;
- `onlyDisplayedColumns` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[link.linkColumn] = singleRowView [explicit]`;

### iconAndBadge

- `iconSource` — `<STRING>`; —; No; —; `<enum:[initials:"Initials", iconClass:"Icon Class", iconClassColumn:"Icon Class Column", imageUrl:"Image URL", imageBlobColumn:"Image BLOB Column"]>`; —; —;
- `iconColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[iconAndBadge.iconSource] = initials` or `attributes[iconAndBadge.iconSource] = iconClassColumn`;
- `imageColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[iconAndBadge.iconSource] = imageBlobColumn`;
- `imageUrl` — `<STRING>`; —; Yes; —; —; maxLength=4000; `attributes[iconAndBadge.iconSource] = imageUrl`;
- `iconCssClasses` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[iconAndBadge.iconSource] = initials` or `attributes[iconAndBadge.iconSource] = iconClassColumn` or `attributes[iconAndBadge.iconSource] = imageBlobColumn` or `attributes[iconAndBadge.iconSource] = imageUrl`;
- `iconCssClasses` — `<STRING>`; —; Yes; —; —; maxLength=255; `attributes[iconAndBadge.iconSource] = iconClass`;
- `iconPosition` — `<STRING>`; —; Yes; `start`; `<enum:[top:"Top", start:"Start", end:"End"]>`; —; `attributes[iconAndBadge.iconSource] is present`;
- `iconDescription` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[iconAndBadge.iconSource] is present`;
- `badgeColumn` — `<STRING>`; —; No; —; —; —; —;
- `badgeLabel` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[iconAndBadge.badgeColumn] is present`;
- `badgeCssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `attributes[iconAndBadge.badgeColumn] is present`;

### heading

- `type` — `<STRING>`; —; Yes; `customHeadings`; `<enum:[columnNames:"Column Names", columnNamesInitcap:"Column Names (InitCap)", customHeadings:"Custom Headings", plsqlFunctionBody:"PL/SQL Function Body", none:"None"]>`; —; —;
- `plsqlFunctionBody` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `attributes[heading.type] = plsqlFunctionBody [explicit]`;
- `fixedTo` — `<STRING>`; —; Yes; `page`; `<enum:[none:"None", region:"Region", page:"Page"]>`; —; —;
- `maxReportHeight` — `<INTEGER>`; —; Yes; —; —; —; `attributes[heading.fixedTo] = region [explicit]`;

### download

- `csvExportEnabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `csvSeparator` — `<STRING>`; —; No; —; —; maxLength=2; `attributes[download.csvExportEnabled] = true [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = csv [explicit]`;
- `csvEnclosedBy` — `<STRING>`; —; No; —; —; maxLength=1; `attributes[download.csvExportEnabled] = true [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = csv [explicit]`;
- `linkText` — `<STRING>`; —; Yes; `Download`; —; maxLength=255; `attributes[download.csvExportEnabled] = true [explicit]`;
- `filename` — `<STRING>`; Specify a name for the CSV download file. If no name is specified, the region name is used followed by the extension .csv.; No; —; —; maxLength=255; `attributes[download.csvExportEnabled] = true [explicit]`;
- `supplementalText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `authorization` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]`;
- `formats` — `<STRING>`; —; Yes; —; `<enum:[csv:"CSV", html:"HTML", excel:"Excel", pdf:"PDF"]>`; acceptsArray, metadataDefault=CSV:HTML:XLSX:PDF; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]`;
- `sendAsEmail` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]`;
- `filename` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]`;
- `supplementalText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] is present [explicit]`;

### overview

- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != pie` and `attributes[chart.type] != donut` and `attributes[chart.type] != gantt` and `attributes[settings.zoomAndScroll] != false [explicit]` and (`attributes[chart.type] = area [explicit]` or `attributes[chart.type] = bar [explicit]` or `attributes[chart.type] = line [explicit]` or `attributes[chart.type] = stock [explicit]` or `attributes[chart.type] = boxPlot [explicit]` or `attributes[chart.type] = lineWithArea [explicit]` or `attributes[chart.type] = combination [explicit]`);
- `height` — `<STRING>`; —; No; —; —; maxLength=5; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != pie` and `attributes[chart.type] != donut` and `attributes[chart.type] != gantt` and `attributes[settings.zoomAndScroll] != false [explicit]` and `attributes[overview.show] = true [explicit]` and (`attributes[chart.type] = area [explicit]` or `attributes[chart.type] = bar [explicit]` or `attributes[chart.type] = line [explicit]` or `attributes[chart.type] = stock [explicit]` or `attributes[chart.type] = boxPlot [explicit]` or `attributes[chart.type] = lineWithArea [explicit]` or `attributes[chart.type] = combination [explicit]`);

### legend

- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `title` — `<STRING>`; Specify the title of the legend.; No; —; —; maxLength=255; `attributes[legend.show] = true [explicit]`;
- `position` — `<STRING>`; —; Yes; `end`; `<enum:[start:"Start", end:"End", selector:"Selector"]>`; —; `attributes[legend.show] = true [explicit]`;
- `selector` — `<STRING>`; —; Yes; —; —; —; `attributes[legend.show] = true [explicit]` and `attributes[legend.position] = selector [explicit]`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; `attributes[legend.show] = true [explicit]`;
- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != gantt`;
- `title` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[legend.show] = true [explicit]` and `attributes[chart.type] != funnel` and `attributes[chart.type] != pyramid`;
- `position` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", start:"Start", end:"End", top:"Top", bottom:"Bottom"]>`; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[legend.show] = true [explicit]` and `attributes[chart.type] != funnel` and `attributes[chart.type] != pyramid`;
- `hideAndShowBehavior` — `<STRING>`; —; Yes; `rescale`; `<enum:[none:"None", rescale:"Rescale", noRescaling:"No Rescaling"]>`; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[legend.show] = true [explicit]`;
- `fontFamily` — `<STRING>`; —; No; —; `<enum:[arial:"Arial", arialBlack:"Arial Black", bookman:"Bookman", comicSansMs:"Comic Sans MS", courier:"Courier", courierNew:"Courier New", garamond:"Garamond", georgia:"Georgia", helvetica:"Helvetica", impact:"Impact", palatino:"Palatino", times:"Times", timesNewRoman:"Times New Roman", trebuchetMs:"Trebuchet MS", verdana:"Verdana"]>`; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[legend.show] = true [explicit]`;
- `fontStyle` — `<STRING>`; —; No; —; `<enum:[normal:"Normal", italic:"Italic", oblique:"Oblique"]>`; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[legend.show] = true [explicit]`;
- `fontSize` — `<STRING>`; —; No; —; `<enum:[8:"8", 10:"10", 12:"12", 14:"14", 16:"16", 18:"18", 20:"20", 22:"22"]>`; —; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[legend.show] = true [explicit]`;
- `fontColor` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != gantt` and `attributes[legend.show] = true [explicit]`;

### printing

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### value

- `pieChartOtherThreshold` — `<NUMBER>`; —; Yes; `0`; —; —; `attributes[chart.type] = pie [explicit]` or `attributes[chart.type] = donut [explicit]`;
- `min` — `<INTEGER>`; —; No; —; —; —; `attributes[chart.type] = pie [explicit]` or `attributes[chart.type] = donut [explicit]`;
- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[chart.type] = statusMeterGauge [explicit]`;
- `valueType` — `<STRING>`; —; Yes; `number`; `<enum:[number:"Number", percent:"Percent"]>`; —; `attributes[chart.type] = statusMeterGauge [explicit]`;
- `position` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", center:"Center", insideIndicatorEdge:"Inside Indicator Edge", outsideIndicatorEdge:"Outside Indicator Edge", outsidePlotArea:"Outside Plot Area", withLabel:"With Label"]>`; —; `attributes[chart.type] = statusMeterGauge [explicit]` and `attributes[gauge.orientation] != circular [explicit]`;
- `format` — `<STRING>`; Specify the type of formatting to be applied to the value on the chart.         The formats Decimal,Percent or Currency only apply to numeric values.         The Date,Time and DateTime formats will only apply to values of that data type on the chart.; No; —; `<enum:[dateShort:"Date - Short", dateMedium:"Date - Medium", dateLong:"Date - Long", dateFull:"Date - Full", timeShort:"Time - Short", timeMedium:"Time - Medium", timeLong:"Time - Long", timeFull:"Time - Full", datetimeShort:"DateTime - Short", datetimeMedium:"DateTime - Medium", datetimeLong:"DateTime - Long", datetimeFull:"DateTime - Full", decimal:"Decimal", currency:"Currency", percent:"Percent"]>`; —; `attributes[chart.type] = statusMeterGauge [explicit]` or `attributes[chart.type] = funnel [explicit]` or `attributes[chart.type] = pyramid [explicit]` or `attributes[chart.type] = pie [explicit]` or `attributes[chart.type] = donut [explicit]`;
- `decimalPlaces` — `<INTEGER>`; Specify the number of decimal places to be applied to the numeric value on the chart.; No; —; —; —; (`attributes[value.format] = decimal` or `attributes[value.format] = currency` or `attributes[value.format] = percent`) and (`attributes[chart.type] = statusMeterGauge [explicit]` or `attributes[chart.type] = funnel [explicit]` or `attributes[chart.type] = pyramid [explicit]` or `attributes[chart.type] = pie [explicit]` or `attributes[chart.type] = donut [explicit]`);
- `currency` — `<STRING>`; —; No; —; —; maxLength=128; `attributes[value.format] = currency` and (`attributes[chart.type] = statusMeterGauge [explicit]` or `attributes[chart.type] = funnel [explicit]` or `attributes[chart.type] = pyramid [explicit]` or `attributes[chart.type] = pie [explicit]` or `attributes[chart.type] = donut [explicit]`);
- `pattern` — `<STRING>`; Specify the numeric pattern to be applied to the numeric value on the chart.; No; —; —; maxLength=30; (`attributes[value.format] = decimal` or `attributes[value.format] = currency` or `attributes[value.format] = percent`) and (`attributes[chart.type] = statusMeterGauge [explicit]` or `attributes[chart.type] = funnel [explicit]` or `attributes[chart.type] = pyramid [explicit]` or `attributes[chart.type] = pie [explicit]` or `attributes[chart.type] = donut [explicit]`);
- `formatScaling` — `<STRING>`; —; Yes; `auto`; `<enum:[none:"None", auto:"Automatic", thousand:"Thousand", million:"Million", billion:"Billion", trillion:"Trillion", quadrillion:"Quadrillion"]>`; —; `attributes[chart.type] = statusMeterGauge [explicit]` or `attributes[chart.type] = funnel [explicit]` or `attributes[chart.type] = pyramid [explicit]` or `attributes[chart.type] = pie [explicit]` or `attributes[chart.type] = donut [explicit]`;

### externalProcessing

- `enabled` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `url` — `<STRING>`; —; Yes; —; —; maxLength=2000; `attributes[externalProcessing.enabled] = true [explicit]`;
- `linkText` — `<STRING>`; —; Yes; —; —; maxLength=2000; `attributes[externalProcessing.enabled] = true [explicit]`;

### genAI

- `naturalLanguageSupport` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `defaultSearchMode` — `<STRING>`; —; Yes; `searchModeAI`; `<enum:[searchModeRow:"Row Search", searchModeAI:"Search with AI"]>`; —; `attributes[genAI.naturalLanguageSupport] = true [explicit]`;
- `reportContext` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `attributes[genAI.naturalLanguageSupport] = true [explicit]`;

### media

- `advancedFormatting` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `htmlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[media.advancedFormatting] = true [explicit]`;
- `source` — `<STRING>`; —; No; —; `<enum:[imageUrl:"Image URL", urlColumn:"URL Column", blobColumn:"BLOB Column"]>`; —; `attributes[media.advancedFormatting] = false [explicit]`;
- `url` — `<STRING>`; —; Yes; —; —; maxLength=4000; `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] = imageUrl`;
- `urlColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] = urlColumn`;
- `blobColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] = blobColumn`;
- `appearance` — `<STRING>`; —; No; —; `<enum:[square:"Square", widescreen:"Widescreen"]>`; —; `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] is present`;
- `sizing` — `<STRING>`; —; Yes; `fit`; `<enum:[fit:"Fit", cover:"Cover"]>`; —; `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] is present`;
- `cssClasses` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=255; —;
- `imageDescription` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] is present`;

### attributes

- `messagesPosition` — `<STRING>`; —; No; —; `<enum:[above:"Above", below:"Below", selector:"Selector"]>`; —; —;
- `messageSelector` — `<STRING>`; —; Yes; —; —; —; `attributes[attributes.messagesPosition] = selector`;
- `unitSystem` — `<STRING>`; —; Yes; `metric`; `<enum:[metric:"Metric", imperial:"Imperial", deriveFromItem:"Derive from Item"]>`; —; —;
- `unitSystemItem` — `<STRING>`; —; Yes; —; —; textCase=UPPER; `attributes[attributes.unitSystem] = deriveFromItem [explicit]`;
- `copyrightNotice` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### searchBar

- `includeSearchBar` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `searchField` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]`;
- `finderDropDown` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[searchBar.searchField] = true [explicit]`;
- `reportsSelectList` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]`;
- `rowsPerPageSelector` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]`;
- `searchButtonLabel` — `<STRING>`; —; No; —; —; maxLength=4000; `attributes[searchBar.includeSearchBar] = true [explicit]`;

### actionsMenu

- `includeActionsMenu` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]`;
- `filter` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `selectColumns` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `rowsPerPage` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `sort` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `controlBreak` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `highlight` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `compute` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `aggregate` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `chart` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `groupBy` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `pivot` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `flashback` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `saveReport` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `savePublicReport` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.saveReport] = true [explicit]`;
- `savePublicReportAuthorization` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.saveReport] = true [explicit]` and `attributes[actionsMenu.savePublicReport] = true [explicit]`;
- `reset` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `help` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `download` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]`;
- `subscription` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]`;

### animation

- `onDisplay` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", alphaFade:"Alpha Fade", zoom:"Zoom", none:"None"]>`; —; —;
- `onDataChange` — `<STRING>`; —; Yes; `auto`; `<enum:[auto:"Automatic", slideToLeft:"Slide to Left", slideToRight:"Slide to Right", none:"None"]>`; —; —;

### blobAttributes

- `mimeTypeColumn` — `<STRING>`; —; No; —; —; —; `attributes[iconAndBadge.iconSource] = imageBlobColumn` or `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] = blobColumn`;
- `lastUpdatedColumn` — `<STRING>`; —; No; —; —; —; `attributes[iconAndBadge.iconSource] = imageBlobColumn` or `attributes[media.advancedFormatting] = false [explicit]` and `attributes[media.source] = blobColumn`;

### tooltip

- `show` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `showSeriesName` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[tooltip.show] = true [explicit]` and `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != gantt`;
- `showGroupName` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[tooltip.show] = true [explicit]` and `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != stock` and `attributes[chart.type] != funnel` and `attributes[chart.type] != pyramid` and `attributes[chart.type] != pie` and `attributes[chart.type] != donut` and `attributes[chart.type] != gantt`;
- `showValue` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[tooltip.show] = true [explicit]` and `attributes[chart.type] != statusMeterGauge` and `attributes[chart.type] != gantt`;
- `showRow` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[tooltip.show] = true [explicit]` and `attributes[chart.type] = gantt [explicit]`;
- `showLabel` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[tooltip.show] = true [explicit]` and `attributes[chart.type] = gantt [explicit]`;
- `showStartDate` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[tooltip.show] = true [explicit]` and `attributes[chart.type] = gantt [explicit]`;
- `showEndDate` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[tooltip.show] = true [explicit]` and `attributes[chart.type] = gantt [explicit]`;
- `showProgress` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[tooltip.show] = true [explicit]` and `attributes[chart.type] = gantt [explicit]`;
- `showBaseline` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[tooltip.show] = true [explicit]` and `attributes[chart.type] = gantt [explicit]`;

### autoRefresh

- `interval` — `<INTEGER>`; —; No; —; —; —; —;

### iconView

- `show` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `custom` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[iconView.show] = true [explicit]`;
- `columnsPerRow` — `<STRING>`; —; Yes; `6`; `<enum:[1:"1", 2:"2", 3:"3", 4:"4", 5:"5", 6:"6", 7:"7", 8:"8", 9:"9"]>`; —; `attributes[iconView.show] = true [explicit]`;
- `linkColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]`;
- `imageSourceColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]`;
- `labelColumn` — `<STRING>`; —; Yes; —; —; —; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]`;
- `imageAttributes` — `<STRING>`; —; No; —; —; maxLength=512; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]`;
- `htmlAltText` — `<STRING>`; —; No; —; —; maxLength=512; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]`;
- `htmlTitleText` — `<STRING>`; —; No; —; —; maxLength=512; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = false [explicit]`;
- `customLink` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[iconView.show] = true [explicit]` and `attributes[iconView.custom] = true [explicit]`;

### detailView

- `show` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `beforeRows` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[detailView.show] = true [explicit]`;
- `forEachRow` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[detailView.show] = true [explicit]`;
- `afterRows` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html, maxLength=4000; `attributes[detailView.show] = true [explicit]`;

### advanced

- `savedReportMappingIdentifier` — `<STRING>`; —; No; —; —; —; —;
- `schemaOverrideItem` — `<STRING>`; —; No; —; —; maxLength=4000, textCase=UPPER; ?;

### description

- `description` — `<STRING>`; Enter a description for this Interactive Report.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### security

- `escapeSpecialChars` — `<BOOLEAN>`; —; Yes; `true`; —; —; `region[identification.type] satisfies: Has "Escape Special Characters" Region Attribute`;


## Additional pre-filter condition context

These original merged conditions are retained for reference. They include unfiltered alternatives and do not establish applicability to the selected plug-in.

### page

- `size` — `<STRING>`; —; Yes; `letter`; `<enum:[letter:"Letter", legal:"Legal", tabloid:"Tabloid", a4:"A4", a3:"A3", custom:"Custom"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `orientation` — `<STRING>`; —; Yes; `landscape`; `<enum:[portrait:"Portrait", landscape:"Landscape"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `units` — `<STRING>`; —; Yes; `inches`; `<enum:[inches:"Inches", millimeters:"Millimeters", centimeters:"Centimeters", points:"Points"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `width` — `<NUMBER>`; —; Yes; `11`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `height` — `<NUMBER>`; —; Yes; `8.5`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `borderWidth` — `<NUMBER>`; —; No; —; —; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `borderColor` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;

### pageHeader

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontWeight` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontSize` — `<INTEGER>`; —; Yes; `12`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `alignment` — `<STRING>`; —; Yes; `center`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `pageHeaderText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;

### performance

- `lazyLoading` — `<BOOLEAN>`; —; Yes; `false`; —; —; `attributes[pagination.partialPageRefresh] = true [explicit]` or `region[identification.type] = interactiveGrid` and `region[source.location] is present [explicit]` or `region[identification.type] satisfies: Lazy Loading Always`;

### columnHeadings

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontWeight` — `<STRING>`; —; Yes; `bold`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontSize` — `<INTEGER>`; —; Yes; `10`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `backgroundColor` — `<STRING>`; —; Yes; `#EEEEEE`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;

### messages

- `noDataFoundIcon` — `<STRING>`; —; No; —; —; maxLength=4000; `attributes[messages.whenNoDataFound] is present` or `?`;

### columns

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontWeight` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontSize` — `<INTEGER>`; —; Yes; `10`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `backgroundColor` — `<STRING>`; —; Yes; `#FFFFFF`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;

### pageFooter

- `font` — `<STRING>`; —; Yes; `helvetica`; `<enum:[helvetica:"Helvetica", times:"Times", courier:"Courier"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontWeight` — `<STRING>`; —; Yes; `normal`; `<enum:[normal:"Normal", bold:"Bold"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontSize` — `<INTEGER>`; —; Yes; `12`; —; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `fontColor` — `<STRING>`; —; Yes; `#000000`; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `alignment` — `<STRING>`; —; Yes; `center`; `<enum:[start:"start", center:"center", end:"end"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;
- `pageFooterText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = excel` or `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = pdf` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = excel [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = pdf [explicit]` or `attributes[printing.enabled] = true [explicit]`;

### download

- `authorization` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; `attributes[enableUsersTo.download] = true [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]`;
- `sendAsEmail` — `<BOOLEAN>`; —; Yes; `true`; —; —; `attributes[enableUsersTo.download] = true [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]`;
- `csvSeparator` — `<STRING>`; —; No; —; —; maxLength=2; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = csv` or `attributes[download.csvExportEnabled] = true [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = csv [explicit]`;
- `csvEnclosedBy` — `<STRING>`; —; No; —; —; maxLength=1; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] = csv` or `attributes[download.csvExportEnabled] = true [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] = csv [explicit]`;
- `filename` — `<STRING>`; —; No; —; —; maxLength=255; `attributes[enableUsersTo.download] = true [explicit]` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]`;
- `supplementalText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `attributes[enableUsersTo.download] = true [explicit]` and `attributes[download.formats] is present` or `attributes[searchBar.includeSearchBar] = true [explicit]` and `attributes[actionsMenu.includeActionsMenu] = true [explicit]` and `attributes[actionsMenu.download] = true [explicit]` and `attributes[download.formats] is present [explicit]`;
