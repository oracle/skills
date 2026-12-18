# standardAttributeConfig

- componentType: `standardAttributeConfig`
- identifierRequired: true
- identifierProperty: `name`
- appliesWhen: `plugin[identification.type] = item` or `plugin[identification.type] = region` or `plugin[identification.type] = process` or `plugin[identification.type] = dynamicAction` or `plugin[identification.type] = restDataSource`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; `<enum:[defaultEndpoint:"Default Endpoint", hasLov:"Has List of Values", hasInitJavaScriptCodeAttribute:"Has "Initialization JavaScript Code" Attribute", regionSourceIsPlainText:"Region Source is Plain Text", regionSourceIsPlsqlFunctionBody:"Region Source is PL/SQL Function Body", regionSourceIsSqlQuery:"Region Source is SQL Query", regionSourceSupportsDifferentDataSources:"Region Source supports different Data Sources"]>`; declarationIdentifier, internalValues=regionSourceIsHtml:"Region Source is HTML", regionSourceIsPlsqlCode:"Region Source is PL/SQL Code", deprecatedValues=regionSourceIsPlsqlFunctionBody, regionSourceIsSqlQuery; `plugin[identification.type] = dynamicAction [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = restDataSource [explicit]`;

### validation

- `required` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### sqlQuery

- `minColumns` — `<INTEGER>`; —; No; —; —; —; (`plugin[identification.type] = dynamicAction [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = restDataSource [explicit]`) and (`standardAttributeConfig[identification.name] = hasLov` or `standardAttributeConfig[identification.name] = regionSourceIsPlsqlFunctionBody` or `standardAttributeConfig[identification.name] = regionSourceIsSqlQuery` or `standardAttributeConfig[identification.name] = regionSourceIsPlsqlCode`);
- `maxColumns` — `<INTEGER>`; —; No; —; —; —; (`plugin[identification.type] = dynamicAction [explicit]` or `plugin[identification.type] = item [explicit]` or `plugin[identification.type] = region [explicit]` or `plugin[identification.type] = restDataSource [explicit]`) and (`standardAttributeConfig[identification.name] = hasLov` or `standardAttributeConfig[identification.name] = regionSourceIsPlsqlFunctionBody` or `standardAttributeConfig[identification.name] = regionSourceIsSqlQuery` or `standardAttributeConfig[identification.name] = regionSourceIsPlsqlCode`);

### default

- `value` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### help

- `helpText` — `<STRING>`; Specify help text for this plug-in attribute. The help text is displayed as context sensitive help for the attribute in the Builder.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### examples

- `examples` — `<STRING>`; Specify examples for this plug-in attribute. The examples are displayed as part of the context sensitive help for the attribute in the Builder.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### dependingOn

- `attribute` — `<@customAttribute>`; —; No; —; —; lovType=COMPONENT; —;
- `conditionType` — `<STRING>`; —; Yes; —; `<enum:[=:"equal to", !=:"not equal to", inList:"in list", notInList:"not in list", isNull:"is null", isNotNull:"is not null"]>`; —; `standardAttributeConfig[dependingOn.attribute] is present`;
- `value` — `<STRING>`; —; Yes; —; —; maxLength=4000; `standardAttributeConfig[dependingOn.attribute] is present` and (`standardAttributeConfig[dependingOn.conditionType] = =` or `standardAttributeConfig[dependingOn.conditionType] = !=`);
- `list` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=4000; `standardAttributeConfig[dependingOn.attribute] is present` and (`standardAttributeConfig[dependingOn.conditionType] = inList` or `standardAttributeConfig[dependingOn.conditionType] = notInList`);
- `alwaysEvaluate` — `<BOOLEAN>`; —; Yes; `true`; —; —; `standardAttributeConfig[dependingOn.attribute] is present`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
