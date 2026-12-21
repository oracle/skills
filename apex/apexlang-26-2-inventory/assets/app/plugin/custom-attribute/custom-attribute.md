# customAttribute

- componentType: `customAttribute`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/plugins/#plugin_type#/#identifier2##theme_static_id#/custom-attributes.apx`

## Properties

### identification (direct group)

- `staticId` — `<STRING>`; Specify the Static ID for this attribute. For Template Components can be referenced in the template using the #STATIC_ID# syntax and                                          for other Plug-in types can be referenced in the code via p_xxxx.attributes.get_varchar2( 'my_static_id' ).; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `apexlangName` — `<STRING>`; —; Yes; —; —; maxLength=40, metadataValidation=`{"regExp":"^([abcdefghijklmnopqrstuvwxyz0-9][abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9]*|APEXLANG\\$[0-9]+)$","error":{"en":"Value must start with a lower case letter (a-z) or digits (0-9) and can only contain letters and digits (0-9)."}}`; —;
- `attribute` — `<INTEGER>`; —; Yes; —; —; —; —;
- `name` — `<STRING>`; Specify the label which is displayed for that attribute in the Oracle APEX Builder.; Yes; —; —; maxLength=255; —;
- `scope` — `<STRING>`; —; Yes; `component`; `<enum:[app:"Application", component:"Component", report:"Report", reportGroup:"Report Group", regionColumn:"Region Column"]>`; —; —;
- `type` — `<STRING>`; —; Yes; `text`; `<enum:[checkboxes:"Checkboxes", color:"Color", html:"HTML", icon:"Icon", integer:"Integer", javaScriptCode:"JavaScript Code", linkToTargetPageUrl:"Link to Target Page/URL", media:"Media", number:"Number", plsqlCode:"PL/SQL Code", plsqlExpressionReturningBoolean:"PL/SQL Expression Returning BOOLEAN", plsqlExpressionReturningVarchar2:"PL/SQL Expression Returning VARCHAR2", plsqlFunctionBodyReturningBoolean:"PL/SQL Function Body Returning BOOLEAN", plsqlFunctionBodyReturningVarchar2:"PL/SQL Function Body Returning VARCHAR2", pageItem:"Page Item", pageItems:"Page Items", pageNumber:"Page Number", pageNumbers:"Page Numbers", regionSqlQueryColumn:"Region SQL Query Column", sqlQuery:"SQL Query", selectList:"Select List", sessionStateValue:"Session State Value", text:"Text", textarea:"Textarea", xml:"XML", yesNo:"Yes/No"]>`; internalValues=authorizationGroup:"Authorization Group", codeLanguage:"Code Language", column:"Column", component:"Component", credential:"Credential", dataLoadDefinitionId:"Data Load Definition ID", dataLoadTableId:"Data Load Table ID", emailTemplate:"Email Template", javaScript-mle:"JavaScript (MLE)", javaScript-mleExpressionReturningBoolean:"JavaScript (MLE) Expression Returning BOOLEAN", javaScript-mleExpressionReturningVarchar2:"JavaScript (MLE) Expression Returning VARCHAR2", javaScript-mleFunctionBodyReturningBoolean:"JavaScript (MLE) Function Body Returning BOOLEAN", javaScript-mleFunctionBodyReturningVarchar2:"JavaScript (MLE) Function Body Returning VARCHAR2", mapBackground:"Map Background", owner:"Owner", plsqlPackage:"PL/SQL Package", plsqlProcedureOrFunction:"PL/SQL Procedure or Function", reportQuery:"Report Query", table:"Table", taskDefinition:"Task Definition", templatePlaceholders:"Template Placeholders", workflowDefinition:"Workflow Definition", restSource:"Rest Source", restOperation:"Rest Operation"; —;

### componentLov

- `type` — `<STRING>`; —; Yes; `static`; `<enum:[static:"Static"]>`; internalValues=component:"Component"; `customAttribute[identification.type] = selectList [explicit]` or `customAttribute[identification.type] = checkboxes [explicit]`;
- `componentType` — `<STRING>`; —; No; —; `<enum:[credential, remoteDatabase, authenticationServer, printServer, restServer, staticWorkspaceFile, appGroup, fileServer, genAI, vectorProvider, app, theme, themeStyle, themeFile, templateOptionGroup, globalTemplateOption, pageTemplate, pageTemplateOption, pageTemplateDisplayPoint, fieldTemplate, fieldTemplateOption, buttonTemplate, buttonTemplateOption, regionTemplate, regionTemplateOption, regionTemplateDisplayPoint, listTemplate, listTemplateOption, breadcrumbTemplate, breadcrumbTemplateOption, calendarTemplate, reportTemplate, reportTemplateOption, popupLovTemplate, plugin, pluginStdAttribute, pluginAttributeGroup, pluginCustomAttribute, pluginAttributeLovEntry, pluginActionTemplate, pluginActionPosition, pluginEvent, pluginFile, pluginSlot, pluginSetting, appItem, appComputation, appProcess, buildOption, authentication, authorization, aclRole, webSrcModule, webSrcOperation, webSrcModuleParam, webSrcModuleDataProfile, webSrcModuleDataProfileColumn, webSrcSyncStep, webSrcSyncStepWsParam, shortcut, appSubstitution, staticAppFile, textMessage, appSetting, pwaShortcut, pwaScreenshot, dualityViewSource, jsonDocumentSource, dualityViewDataProfile, dualityViewDataProfileColumn, jsonCollectionDataProfile, jsonCollectionDataProfileColumn, aiAgent, aiAgentTool, aiAgentToolParam, classicNavBar, breadcrumb, breadcrumbEntry, list, listEntry, lov, lovWsParam, lovEntry, lovColumn, webServiceReference, webServiceReferenceOperation, webServiceRefOperParamI, webServiceRefOperParamO, webServiceRefOperParamA, webServiceRefOperParamH, dataLoadTable, dataLoadRule, dataLoadLookup, tabSet, reportLayout, reportQuery, reportQueryStatement, reportQueryStmtWsParam, automation, automationWsParam, automationAction, emailTemplate, dataLoadDefinition, dataLoadDefDataProfile, dataLoadDefDataProfileColumn, taskDef, taskDefParam, taskDefAction, taskDefParticipant, languageMap, dynamicTranslation, concatenatedFile, searchConfig, searchConfigWsParam, pageGroup, tree, developerComment, supportObjects, supportObjectsSubstitution, supportObjectsBuildOption, supportObjectsValidation, supportObjectsInstall, supportObjectsInstallObject, supportObjectsUpgrade, page, region, pageItem, button, dynamicActionEvent, dynamicActionAction, pageMetaTag, validation, pageComputation, pageProcess, pageProcessWsParam, branch, regionPluginAttributes, irAttributes, irColumnGroup, irColumn, irPrintAttr, irSavedReport, irSavedReportColumn, irSavedReportCompute, irSavedReportSort, irSavedReportAggregate, irSavedReportFilter, irSavedReportCtrlBreak, irSavedReportHighlight, irSavedReportChart, irSavedReportGroupBy, irSavedReportGroupByCol, irSavedReportGroupByAgg, irSavedReportGroupBySort, irSavedReportPivot, irSavedReportPivotCol, irSavedReportPivotRow, irSavedReportPivotAgg, irSavedReportPivotSort, pageProcessWsParamIn, pageProcessWsParamOut, pageProcessWsParamAuth, pageProcessInvokeApiParam, classicReport, classicReportColumn, classicReportPrintAttr, tabularForm, tabularFormColumn, tabularFormPrintAttr, classicCalendar, regionColumn, regionTmplColumn, jetChart, jetChartSeries, jetChartAxes, jetChartWsParam, igAttributes, igColumnGroup, igColumn, igPrintAttr, igSavedReport, igSavedReportColumn, igSavedReportFilter, igSavedReportSort, igSavedReportAggregate, igSavedReportCtrlBreak, igSavedReportHighlight, igSavedReportChart, regionWsParam, facet, facetGroup, facetGroupItem, sfilter, sfilterGroup, sfilterGroupItem, card, cardAction, mapRegion, mapLayer, mapLayerWsParam, mapBackground, pageProcessTaskParam, searchRegionSources, regionAction, irColumnAction, regionActionMenuEntry, irColumnActionMenuEntry, buttonMenuEntry, regionActionMenuEntryAction, regionActionButtonAction, pageButtonAction, cardButtonAction, buttonActionMenuEntryAction, irActionButtonAction, irActionMenuEntryAction, workflow, workflowParam, workflowVersion, workflowActivity, workflowVariable, workflowActivityVariable, workflowParticipant, workflowTransition, workflowBranch, workflowParallelBranch, pageProcessWfParam, wfActivityTaskParam, wfActivityInvokeApiParam, wfActivityWsParam, wfActivityWfParam, componentGroup, compGrpComponent]>`; —; `customAttribute[identification.type] = component [explicit]`;
- `onDeleteBehavior` — `<STRING>`; —; No; —; `<enum:[cascade:"Cascade", setToNull:"Set to NULL"]>`; —; `customAttribute[identification.type] = component [explicit]` and `customAttribute[componentLov.componentType] is present`;
- `nullText` — `<STRING>`; —; No; —; —; maxLength=255; `customAttribute[identification.type] != yesNo [explicit]` and `customAttribute[validation.required] = false [explicit]` and (`customAttribute[identification.type] = selectList [explicit]` or `customAttribute[identification.type] = component [explicit]`);

### validation

- `required` — `<BOOLEAN>`; —; Yes; `false`; —; —; `customAttribute[identification.type] != yesNo [explicit]`;
- `maxLength` — `<NUMBER>`; —; No; —; —; —; `customAttribute[identification.type] = text [explicit]` or `customAttribute[identification.type] = textarea [explicit]` or `customAttribute[identification.type] = number [explicit]` or `customAttribute[identification.type] = integer [explicit]`;
- `minColumns` — `<NUMBER>`; —; No; —; —; —; `customAttribute[identification.type] = sqlQuery [explicit]`;
- `maxColumns` — `<NUMBER>`; —; No; —; —; —; `customAttribute[identification.type] = sqlQuery [explicit]`;
- `textCase` — `<STRING>`; —; No; —; `<enum:[uppercase:"Uppercase", lowercase:"Lowercase"]>`; —; `customAttribute[identification.type] = text [explicit]` or `customAttribute[identification.type] = textarea [explicit]`;

### security

- `escapeMode` — `<STRING>`; —; Yes; `html`; `<enum:[html:"HTML", htmlAttribute:"HTML Attribute", stripHtml:"Strip HTML", raw:"Raw"]>`; —; `plugin[identification.type] = templateComponent [explicit]`;

### appearance

- `attributeGroup` — `<@attributeGroup>`; —; No; —; —; lovType=COMPONENT; `plugin[identification.type] = templateComponent [explicit]` or `plugin[identification.type] = dynamicAction [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = process [explicit]` or `plugin[identification.type] = genAITool [explicit]`;
- `sequence` — `<NUMBER>`; Specify the display sequence for this plug-in attribute in the Oracle APEX Builder.; Yes; —; —; —; —;

### builder

- `common` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `showInWizard` — `<BOOLEAN>`; —; Yes; `true`; —; —; `plugin[identification.type] != templateComponent [explicit]`;
- `unit` — `<STRING>`; —; No; —; —; maxLength=30; `customAttribute[identification.type] = text [explicit]` or `customAttribute[identification.type] = number [explicit]` or `customAttribute[identification.type] = integer [explicit]`;
- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; `customAttribute[identification.type] = text [explicit]` or `customAttribute[identification.type] = textarea [explicit]` or `customAttribute[identification.type] = html [explicit]` or `customAttribute[identification.type] = xml [explicit]`;
- `includeColumnsInItemsPicker` — `<BOOLEAN>`; —; Yes; `false`; —; —; (`plugin[identification.type] = region [explicit]` or `plugin[identification.type] = process [explicit]`) and (`customAttribute[identification.type] = text [explicit]` or `customAttribute[identification.type] = textarea [explicit]` or `customAttribute[identification.type] = html [explicit]` or `customAttribute[identification.type] = xml [explicit]` or `customAttribute[identification.type] = sqlQuery [explicit]` or `customAttribute[identification.type] = plsqlCode [explicit]` or `customAttribute[identification.type] = plsqlExpressionReturningVarchar2 [explicit]` or `customAttribute[identification.type] = plsqlExpressionReturningBoolean [explicit]` or `customAttribute[identification.type] = plsqlFunctionBodyReturningVarchar2 [explicit]` or `customAttribute[identification.type] = plsqlFunctionBodyReturningBoolean [explicit]` or `customAttribute[identification.type] = javaScriptCode [explicit]` or `customAttribute[identification.type] = pageItem [explicit]` or `customAttribute[identification.type] = pageItems [explicit]` or `customAttribute[identification.type] = linkToTargetPageUrl [explicit]`);
- `displayWidth` — `<NUMBER>`; —; No; —; —; —; `plugin[identification.type] != templateComponent [explicit]` and (`customAttribute[identification.type] = text [explicit]` or `customAttribute[identification.type] = textarea [explicit]` or `customAttribute[identification.type] = number [explicit]` or `customAttribute[identification.type] = integer [explicit]`);

### templateSupport

- `type` — `<STRING>`; —; No; —; `<enum:[substitutions:"Substitutions", templateDirectivesClient:"Template Directives - Client"]>`; internalValues=templateDirectivesServer:"Template Directives - Server"; `plugin[identification.type] != templateComponent [explicit]`;
- `customSubstitutions` — `<STRING>`; —; No; —; —; acceptsArray; `plugin[identification.type] != templateComponent [explicit]` and (`customAttribute[templateSupport.type] = templateDirectivesClient` or `customAttribute[templateSupport.type] = templateDirectivesServer`) and (`customAttribute[identification.type] = html [explicit]` or `customAttribute[identification.type] = textarea [explicit]`);

### accessibility

- `importantForAccessibility` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `customAttribute[accessibility.importantForAccessibility] = true [explicit]`;

### default

- `value` — `<BOOLEAN>`; —; Yes; `false`; —; —; `customAttribute[identification.type] = yesNo [explicit]`;
- `value` — `<STRING>`; —; Conditional; —; —; multiline, fenceLanguage=none, maxLength=4000, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"2210","hasToExist":true,"type":"IN_LIST","values":["CHECKBOXES","SELECT LIST"]},{"propertyId":"2214","hasToExist":true,"type":"EQUALS","value":"Y"}]}; `customAttribute[identification.type] != media` and `customAttribute[identification.type] != yesNo`;
- `sampleDataValue` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `plugin[identification.type] = templateComponent [explicit]` or `plugin[identification.type] = region [explicit]`;

### supports

- `components` — `<STRING>`; —; No; —; `<enum:[pageItems:"Page Items", interactiveGridColumns:"Interactive Grid Columns", facets:"Facets", facetGroupItems:"Facet Group Items", filters:"Filters", filterGroupItems:"Filter Group Items"]>`; acceptsArray, internalValues=facets:"Facets", facetGroupItems:"Facet Group Items", filters:"Filters", filterGroupItems:"Filter Group Items"; `plugin[identification.type] = item [explicit]` and `customAttribute[identification.scope] != app [explicit]`;
- `components` — `<STRING>`; —; No; —; `<enum:[pageProcesses:"Page Processes", automationActions:"Automation Actions", taskDefinitionActions:"Task Definition Actions", workflowActivities:"Workflow Activities"]>`; acceptsArray; `plugin[identification.type] = process [explicit]` and `customAttribute[identification.scope] != app [explicit]`;
- `dataTypes` — `<STRING>`; —; Yes; `varchar2`; `<enum:[varchar2:"Varchar2", number:"Number", date:"Date", timestamp:"Timestamp", timestampWithTimeZone:"Timestamp with Time Zone", timestampWithLocalTimeZone:"Timestamp with Local Time Zone", intervalYearToMonth:"Interval Year to Month", intervalDayToSecond:"Interval Day to Second", blob:"Blob", clob:"Clob", bfile:"Bfile", rowid:"Rowid"]>`; acceptsArray; `customAttribute[identification.type] = regionSqlQueryColumn [explicit]` or `customAttribute[identification.type] = column [explicit]` or `customAttribute[identification.type] = sessionStateValue [explicit]`;

### dependingOn

- `attribute` — `<@customAttribute>`; —; No; —; —; lovType=COMPONENT; —;
- `conditionType` — `<STRING>`; —; Yes; —; `<enum:[=:"equal to", !=:"not equal to", inList:"in list", notInList:"not in list", isNull:"is null", isNotNull:"is not null"]>`; —; `customAttribute[dependingOn.attribute] is present`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `customAttribute[dependingOn.attribute] is present` and (`customAttribute[dependingOn.conditionType] = =` or `customAttribute[dependingOn.conditionType] = !=`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `customAttribute[dependingOn.attribute] is present` and (`customAttribute[dependingOn.conditionType] = inList` or `customAttribute[dependingOn.conditionType] = notInList`);
- `alwaysEvaluate` — `<BOOLEAN>`; —; Yes; `true`; —; —; `customAttribute[dependingOn.attribute] is present`;
- `parentAttribute` — `<@customAttribute>`; —; No; —; —; lovType=COMPONENT; `customAttribute[identification.type] = table [explicit]` or `customAttribute[identification.type] = column [explicit]` or `customAttribute[identification.type] = plsqlPackage [explicit]` or `customAttribute[identification.type] = plsqlProcedureOrFunction [explicit]` or `customAttribute[identification.type] = restOperation [explicit]`;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### examples

- `examples` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `showDeprecatedAttributeForValues` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=30; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
