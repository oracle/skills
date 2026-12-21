# plugin

- componentType: `plugin`
- identifierRequired: true
- identifierProperty: `apexlangName`
- filePath: `shared-components/plugins/#plugin_type#/#identifier2##theme_static_id#/plugin.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The name of your plug-in.; Yes; —; —; maxLength=255; —;
- `apexlangName` — `<STRING>`; Enter the camelCase name for this plug-in as it appears in an APEXlang file. Caution: Changing it may prevent existing APEXlang files from being imported.; Yes; —; —; declarationIdentifier, maxLength=40, metadataValidation=`{"regExp":"^([abcdefghijklmnopqrstuvwxyz0-9][abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0-9]*|APEXLANG\\$[0-9]+)$","error":{"en":"Value must start with a lower case letter (a-z) or digits (0-9) and can only contain letters and digits (0-9)."}}`; —;
- `staticId` — `<STRING>`; —; Yes; —; —; maxLength=45, textCase=UPPER, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `type` — `<STRING>`; —; Yes; `templateComponent`; `<enum:[templateComponent:"Template Component", item:"Item", region:"Region", dynamicAction:"Dynamic Action", genAITool:"Generative AI Tool", process:"Process", authenticationScheme:"Authentication Scheme", authorizationScheme:"Authorization Scheme", restDataSource:"REST Data Source"]>`; internalValues=interactiveReportColumn:"Interactive Report Column"; —;
- `theme` — `<@theme>`; —; No; —; —; lovType=COMPONENT; `plugin[identification.type] = templateComponent [explicit]`;

### templateComponent

- `availableAs` — `<STRING>`; —; No; —; `<enum:[partial:"Single (Partial)", report:"Multiple (Report)", regionOnly:"Region Only"]>`; acceptsArray; `plugin[identification.type] = templateComponent [explicit]`;
- `partial` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `plugin[identification.type] = templateComponent [explicit]`;
- `reportBody` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `plugin[identification.type] = templateComponent [explicit]` and `plugin[templateComponent.availableAs] = report`;
- `reportGroup` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `plugin[identification.type] = templateComponent [explicit]` and `plugin[templateComponent.availableAs] = report`;
- `reportRow` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `plugin[identification.type] = templateComponent [explicit]` and `plugin[templateComponent.availableAs] = report`;
- `reportContainer` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `plugin[identification.type] = templateComponent [explicit]` and `plugin[templateComponent.availableAs] = report`;
- `translateTemplates` — `<BOOLEAN>`; —; Yes; `false`; —; —; `plugin[identification.type] = templateComponent [explicit]`;
- `defaultEscapeMode` — `<STRING>`; —; Yes; `html`; `<enum:[html:"HTML", htmlAttribute:"HTML Attribute", stripHtml:"Strip HTML", raw:"Raw"]>`; —; `plugin[identification.type] = templateComponent [explicit]`;
- `numberOfLazyLoadingSkeletons` — `<INTEGER>`; —; No; —; —; —; `plugin[identification.type] = templateComponent [explicit]` and `plugin[templateComponent.availableAs] = report`;

### defaultSlots

- `regions` — `<STRING>`; —; No; —; —; lovType=SLOTS; `plugin[identification.type] = templateComponent [explicit]`;
- `items` — `<STRING>`; —; No; —; —; lovType=SLOTS; `plugin[identification.type] = templateComponent [explicit]`;
- `buttons` — `<STRING>`; —; No; —; —; lovType=SLOTS; `plugin[identification.type] = templateComponent [explicit]`;

### aiTool

- `executionLocation` — `<STRING>`; —; Yes; `serverSide`; `<enum:[clientSide:"Client-side", serverSide:"Server-side"]>`; —; `plugin[identification.type] = genAITool [explicit]`;
- `supportedExecutionPoints` — `<STRING>`; —; Yes; `onDemand`; `<enum:[augmentSystemPrompt:"Augment System Prompt", onDemand:"On Demand"]>`; acceptsArray; `plugin[identification.type] = genAITool [explicit]`;

### onDemand

- `description` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `plugin[identification.type] = genAITool [explicit]` and `plugin[aiTool.supportedExecutionPoints] = onDemand [explicit]`;
- `parameters` — `<STRING>`; —; Yes; `noParameters`; `<enum:[noParameters:"No Parameters", definedByAiTool:"Defined by AI Tool", definedByPlugIn:"Defined by Plug-in"]>`; —; `plugin[identification.type] = genAITool [explicit]` and `plugin[aiTool.supportedExecutionPoints] = onDemand [explicit]`;
- `parametersJsonSchema` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=json; `plugin[identification.type] = genAITool [explicit]` and `plugin[aiTool.supportedExecutionPoints] = onDemand [explicit]` and `plugin[onDemand.parameters] = definedByPlugIn [explicit]`;

### component

- `supports` — `<STRING>`; —; Yes; —; `<enum:[pageItems:"Page Items", interactiveGridColumns:"Interactive Grid Columns", facets:"Facets", facetGroupItems:"Facet Group Items", filters:"Filters", filterGroupItems:"Filter Group Items"]>`; acceptsArray, metadataDefault=APEX_APPLICATION_PAGE_ITEMS:APEX_APPL_PAGE_IG_COLUMNS, internalValues=facets:"Facets", facetGroupItems:"Facet Group Items", filters:"Filters", filterGroupItems:"Filter Group Items"; `plugin[identification.type] = item [explicit]`;
- `supports` — `<STRING>`; —; Yes; —; `<enum:[pageProcesses:"Page Processes", automationActions:"Automation Actions", taskDefinitionActions:"Task Definition Actions", workflowActivities:"Workflow Activities"]>`; acceptsArray, metadataDefault=APEX_APPLICATION_PAGE_PROC:APEX_APPL_AUTOMATION_ACTIONS:APEX_APPL_TASKDEF_ACTIONS:APEX_APPL_WORKFLOW_ACTIVITIES; `plugin[identification.type] = process [explicit]`;
- `supportsSessionStateDataTypes` — `<STRING>`; —; Yes; `varchar2`; `<enum:[varchar2:"VARCHAR2", clob:"CLOB", boolean:"BOOLEAN"]>`; acceptsArray; `plugin[identification.type] = item [explicit]`;
- `standardAttributes` — `<STRING>`; —; No; —; `<enum:[visibleWidget, standardFormElement, sessionStateChangeable, readOnlyAttr, escapeSpecialCharsAttr, quickPickAttrs, sourceAttrs, formatMaskDateOnly, formatMaskNumberOnly, elementAttrs, widthAttrs, heightAttr, elementOptionAttr, placeholderAttr, iconAttr, encryptSessionStateAttr, listOfValues, lovDisplayNullAttrs, cascadingLovAttrs, joinLovforColumnDisplay, filter, link, initJavascriptCodeAttr, facetGatherOccurrences, facetShowSelectedFirst, facetMaxDisplayedEntries, facetClientSideFiltering, facetLovDisplayNullValue, aiEnabled, configurableAiEnabled, configurableAiSystemPrompt, requiresAiChatWidget, alwaysMultipleValues, optionalMultipleValues]>`; acceptsArray, internalValues=facetGatherOccurrences:"Facet: Gather Occurrences", facetShowSelectedFirst:"Facet: Show Selected First", facetMaxDisplayedEntries:"Facet: Maximum Displayed Entries", facetClientSideFiltering:"Facet: Client-Side Filtering", facetLovDisplayNullValue:"Facet: LOV Display Null Value", aiEnabled:"AI Enabled", configurableAiEnabled:"Configurable "AI Enabled"", configurableAiSystemPrompt:"Configurable "AI System Prompt"", requiresAiChatWidget:"Requires AI Chat Widget"; `plugin[identification.type] = item [explicit]`;
- `standardAttributes` — `<STRING>`; —; No; —; `<enum:[rowSelection:"Has Row Selection Support", regionTemplateAttr:"Has Region Template Attribute"]>`; acceptsArray; `plugin[identification.type] = templateComponent [explicit]`;
- `standardAttributes` — `<STRING>`; —; No; —; `<enum:[regionSourceSupportsDifferentDataSources, regionSourceIsSqlQuery, regionSourceIsPlsqlCode, regionSourceIsPlsqlFunctionBody, regionSourceIsHtml, regionSourceIsPlainText, pageItemsToSubmitAttr, orderByAttr, noOfFetchedRowsAttr, noDataFoundMessageAttr, escapeSpecialCharsRegionAttr, initJavascriptCodeAttr, regionColumns, headingColumnAttr, headingAlignmentColumnAttr, alignmentColumnAttr, cssClassColumnAttr, customAttrsColumnAttr, escapeSpecialCharsColumnAttr, supportsFacetedSearchSmartFilters, lazyLoading, lazyLoadingAlways, isEditable, aiEnabled, configurableAiEnabled, configurableAiSystemPrompt, requiresAiChatWidget]>`; acceptsArray, internalValues=regionSourceIsPlsqlCode:"Region Source is PL/SQL Code", regionSourceIsHtml:"Region Source is HTML", lazyLoading:"Lazy Loading", lazyLoadingAlways:"Lazy Loading Always", isEditable:"Is Editable", aiEnabled:"AI Enabled", configurableAiEnabled:"Configurable "AI Enabled"", configurableAiSystemPrompt:"Configurable "AI System Prompt"", requiresAiChatWidget:"Requires AI Chat Widget", deprecatedValues=regionSourceIsSqlQuery, regionSourceIsPlsqlFunctionBody; `plugin[identification.type] = region [explicit]`;
- `standardAttributes` — `<STRING>`; —; No; —; `<enum:[forItem:"For Item(s)", forButton:"For Button", forRegion:"For Region", forJquerySelector:"For jQuery Selector", forJavaScriptExpression:"For JavaScript Expression", forTriggeringElement:"For Triggering Element", forEventSource:"For Event Source", affectedElementRequired:"Affected Element Required", defaultFireOnInitialization:"Check "Fire on Initialization"", stopExecutionOnErrorAttr:"Has "Stop Execution on Error" Attribute", waitForResultAttr:"Has "Wait For Result" Attribute", initJavascriptCodeAttr:"Has "Initialization JavaScript Code" Attribute", aiEnabled:"AI Enabled", configurableAiEnabled:"Configurable "AI Enabled"", configurableAiSystemPrompt:"Configurable "AI System Prompt"", requiresAiChatWidget:"Requires AI Chat Widget"]>`; acceptsArray, internalValues=aiEnabled:"AI Enabled", configurableAiEnabled:"Configurable "AI Enabled"", configurableAiSystemPrompt:"Configurable "AI System Prompt"", requiresAiChatWidget:"Requires AI Chat Widget"; `plugin[identification.type] = dynamicAction [explicit]`;
- `standardAttributes` — `<STRING>`; —; No; —; `<enum:[sessionNotValidAttr:"Has Session not Valid Attribute", hasLoginPage:"Has Login Page In Application"]>`; acceptsArray; `plugin[identification.type] = authenticationScheme [explicit]`;
- `standardAttributes` — `<STRING>`; —; No; —; `<enum:[defaultEndpoint:"Default Endpoint", doNotTestEndpoint:"Do Not Test Endpoint"]>`; acceptsArray; `plugin[identification.type] = restDataSource [explicit]`;
- `standardAttributes` — `<STRING>`; —; No; —; `<enum:[region:"Region", regionRequired:"Region Required", waitForCompletion:"Wait For Completion", form:"Form", aiEnabled:"AI Enabled", configurableAiEnabled:"Configurable "AI Enabled"", configurableAiSystemPrompt:"Configurable "AI System Prompt""]>`; acceptsArray, internalValues=form:"Form", aiEnabled:"AI Enabled", configurableAiEnabled:"Configurable "AI Enabled"", configurableAiSystemPrompt:"Configurable "AI System Prompt""; `plugin[identification.type] = process [explicit]`;

### source

- `plsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql; `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = dynamicAction [explicit]` or `plugin[identification.type] = process [explicit]` or `plugin[identification.type] = authorizationScheme [explicit]` or `plugin[identification.type] = authenticationScheme [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = restDataSource [explicit]` or `plugin[identification.type] = genAITool [explicit]`;
- `sampleData` — `<STRING>`; —; No; —; `<enum:[employees:"Employees", tasks:"Tasks", products:"Products", projects:"Projects"]>`; —; `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = templateComponent [explicit]`;

### callbacks

- `apiInterface` — `<STRING>`; —; Yes; `procedure`; `<enum:[procedure:"Procedure", procedureWithLegacyAttributes:"Procedure with Legacy Attributes", function:"Function"]>`; deprecatedValues=procedureWithLegacyAttributes, function; `plugin[identification.type] != templateComponent` and `plugin[identification.type] != genAITool`;
- `renderProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = dynamicAction [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = genAITool [explicit]` and `plugin[aiTool.executionLocation] = clientSide [explicit]`;
- `metaDataProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = item [explicit]`;
- `sessionSentryProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = authenticationScheme [explicit]`;
- `invalidSessionProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = authenticationScheme [explicit]`;
- `authenticationProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = authenticationScheme [explicit]`;
- `postLogoutProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = authenticationScheme [explicit]`;
- `ajaxProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = authenticationScheme [explicit]` or `plugin[identification.type] = dynamicAction [explicit]` or `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = item [explicit]`;
- `validationProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = item [explicit]`;
- `executionFunctionProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = authorizationScheme [explicit]` or `plugin[identification.type] = process [explicit]` or `plugin[identification.type] = genAITool [explicit]` and `plugin[aiTool.executionLocation] = serverSide [explicit]`;
- `completionFunctionProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = process [explicit]` and `plugin[component.standardAttributes] = waitForCompletion`;
- `terminationFunctionProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = process [explicit]` and `plugin[component.standardAttributes] = waitForCompletion`;
- `restSourceCapabilitiesProcedure` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = restDataSource [explicit]`;
- `restSourceFetchProcedure` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = restDataSource [explicit]`;
- `restSourceDmlProcedure` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = restDataSource [explicit]`;
- `restSourceExecuteProcedure` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = restDataSource [explicit]`;
- `aiRequestHandlerProcedure` — `<STRING>`; —; No; —; —; maxLength=255; (`plugin[component.standardAttributes] = configurableAiEnabled` or `plugin[component.standardAttributes] = aiEnabled`) and (`plugin[identification.type] = region [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = dynamicAction [explicit]`);
- `aiResponseHandlerProcedure` — `<STRING>`; —; No; —; —; maxLength=255; (`plugin[component.standardAttributes] = configurableAiEnabled` or `plugin[component.standardAttributes] = aiEnabled`) and (`plugin[identification.type] = region [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = dynamicAction [explicit]`);
- `restSourceDiscoverProcedure` — `<STRING>`; —; No; —; —; maxLength=255; `plugin[identification.type] = restDataSource [explicit]`;

### advanced

- `filePrefix` — `<STRING>`; Determines the virtual path the Web server uses to point to the files of the plug-in. Do not specify anything to reference files which are stored with your plug-in definition in the database. For performance reasons you can also store your plug-in files on your Web Server. Use &#35\;APEX_FILES&#35\; or any valid URL to reference them.; No; —; —; maxLength=255; —;
- `category` — `<STRING>`; —; No; —; `<enum:[component:"Component", effect:"Effect", execute:"Execute", initialize:"Initialize", miscellaneous:"Miscellaneous", navigation:"Navigation", notification:"Notification", style:"Style", ai:"AI"]>`; internalValues=builtInComponents:"Built-in Components", appComponents:"Application Components", themeComponents:"Theme Components"; `plugin[identification.type] = dynamicAction [explicit]`;
- `quickPick` — `<BOOLEAN>`; —; Yes; `false`; —; —; `plugin[identification.type] = templateComponent [explicit]`;
- `substituteAttributeValues` — `<BOOLEAN>`; —; Yes; `false`; —; —; `plugin[identification.type] != templateComponent` and `plugin[identification.type] != genAITool` and (`plugin[callbacks.apiInterface] = function` or `plugin[callbacks.apiInterface] = procedureWithLegacyAttributes`) or `?`;
- `deprecated` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `legacy` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### css

- `fileUrls` — `<STRING>`; Enter Cascading Style Sheet file URLs to be loaded with this plug-in. Each URL has to be written on a new line. If you provide a minified version of your file you can use the substitution string #MIN# to include .min, or #MIN_DIRECTORY# to include minified/ in your file URL for a regular page view, and an empty string if the page is viewed in debug mode. You also have access to the substitution string #PLUGIN_FILES# to substitute with the value of the plug-in's file prefix. File URLs you enter here will be emitted within the #APEX_CSS# substitution string in the page template. Note: You do not need to include opening or closing link tags, just the file URL.; No; —; —; acceptsArray, maxLength=4000; `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = dynamicAction [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = templateComponent [explicit]` or `plugin[identification.type] = genAITool [explicit]` and `plugin[aiTool.executionLocation] = clientSide [explicit]`;

### javaScript

- `fileUrls` — `<STRING>`; Enter JavaScript file URLs for code to be loaded with this plug-in. Each URL has to be written on a new line. If you provide a minified version of your file you can use the substitution string #MIN# to include .min, or #MIN_DIRECTORY# to include minified/ in your file URL for a regular page view, and an empty string if the page is viewed in debug mode. You also have access to the substitution string #PLUGIN_FILES# to substitute the value of the plug-in's file prefix. JavaScript file URLs you enter here will be emitted within the #GENERATED_JAVASCRIPT# substitution string in the page template. Note: You do not need to include opening or closing script tags, just the file URL.; No; —; —; acceptsArray, maxLength=4000; `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = dynamicAction [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = templateComponent [explicit]` or `plugin[identification.type] = genAITool [explicit]` and `plugin[aiTool.executionLocation] = clientSide [explicit]`;

### information

- `version` — `<STRING>`; —; No; —; —; maxLength=30; —;
- `aboutUrl` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### subscription

- `master` — `<@plugin>`; —; No; —; —; lovType=COMPONENT; —;
- `subscribeComponentSettings` — `<BOOLEAN>`; —; Yes; `true`; —; —; `plugin[subscription.master] is present`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
