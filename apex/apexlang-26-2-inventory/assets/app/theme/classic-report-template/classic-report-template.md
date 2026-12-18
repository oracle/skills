# classicReportTemplate

- componentType: `classicReportTemplate`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/themes/<name>/classic-report-templates/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; The display name of this template.; Yes; —; —; maxLength=255; —;
- `templateClass` — `<STRING>`; —; No; —; `<enum:[borderless:"Borderless", horizontalBorder:"Horizontal Border", oneColumnUnorderedList:"One Column Unordered List", standard:"Standard", standardAlternatingRowColors:"Standard, Alternating Row Colors", valueAttributePairs:"Value Attribute Pairs", custom1:"Custom 1", custom2:"Custom 2", custom3:"Custom 3", custom4:"Custom 4", custom5:"Custom 5", custom6:"Custom 6", custom7:"Custom 7", custom8:"Custom 8"]>`; —; —;
- `type` — `<STRING>`; —; No; —; `<enum:[genericColumns:"Generic Columns (column template)", namedColumn:"Named Column (row template)"]>`; —; —;

### templateOptions

- `preset` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;
- `default` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; —;

### reportTemplate

- `top` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns` or `classicReportTemplate[identification.type] = namedColumn`;
- `bottom` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### columnTemplates

- `beforeHeading` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns`;
- `heading` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns` or `classicReportTemplate[identification.type] = namedColumn`;
- `afterHeading` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns`;
- `beforeEachRow` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns`;

### columnTemplate1

- `template` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns`;
- `conditionType` — `<STRING>`; —; No; —; `<enum:[plsqlExpression:"Use Based on PL/SQL Expression", evenRowNos:"Use for Even Numbered Rows", oddRowNos:"Use for Odd Numbered Rows"]>`; —; `classicReportTemplate[identification.type] = genericColumns` and `classicReportTemplate[columnTemplate1.template] is present`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `classicReportTemplate[identification.type] = genericColumns` and `classicReportTemplate[columnTemplate1.template] is present` and `classicReportTemplate[columnTemplate1.conditionType] = plsqlExpression`;

### columnTemplate2

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns`;
- `conditionType` — `<STRING>`; —; No; —; `<enum:[plsqlExpression:"Use Based on PL/SQL Expression", evenRowNos:"Use for Even Numbered Rows", oddRowNos:"Use for Odd Numbered Rows"]>`; —; `classicReportTemplate[identification.type] = genericColumns` and `classicReportTemplate[columnTemplate2.template] is present`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `classicReportTemplate[identification.type] = genericColumns` and `classicReportTemplate[columnTemplate2.template] is present` and `classicReportTemplate[columnTemplate2.conditionType] = plsqlExpression`;

### columnTemplate3

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns`;
- `conditionType` — `<STRING>`; —; No; —; `<enum:[plsqlExpression:"Use Based on PL/SQL Expression", evenRowNos:"Use for Even Numbered Rows", oddRowNos:"Use for Odd Numbered Rows"]>`; —; `classicReportTemplate[identification.type] = genericColumns` and `classicReportTemplate[columnTemplate3.template] is present`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `classicReportTemplate[identification.type] = genericColumns` and `classicReportTemplate[columnTemplate3.template] is present` and `classicReportTemplate[columnTemplate3.conditionType] = plsqlExpression`;

### columnTemplate4

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns`;
- `conditionType` — `<STRING>`; —; No; —; `<enum:[plsqlExpression:"Use Based on PL/SQL Expression", evenRowNos:"Use for Even Numbered Rows", oddRowNos:"Use for Odd Numbered Rows"]>`; —; `classicReportTemplate[identification.type] = genericColumns` and `classicReportTemplate[columnTemplate4.template] is present`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `classicReportTemplate[identification.type] = genericColumns` and `classicReportTemplate[columnTemplate4.template] is present` and `classicReportTemplate[columnTemplate4.conditionType] = plsqlExpression`;

### rowTemplate1

- `template` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = namedColumn`;
- `conditionType` — `<STRING>`; —; No; —; `<enum:[plsqlExpression:"Use Based on PL/SQL Expression", evenRowNos:"Use for Even Numbered Rows", oddRowNos:"Use for Odd Numbered Rows"]>`; —; `classicReportTemplate[identification.type] = namedColumn` and `classicReportTemplate[rowTemplate1.template] is present`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `classicReportTemplate[identification.type] = namedColumn` and `classicReportTemplate[rowTemplate1.template] is present` and `classicReportTemplate[rowTemplate1.conditionType] = plsqlExpression`;

### rowTemplate2

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = namedColumn`;
- `conditionType` — `<STRING>`; —; No; —; `<enum:[plsqlExpression:"Use Based on PL/SQL Expression", evenRowNos:"Use for Even Numbered Rows", oddRowNos:"Use for Odd Numbered Rows"]>`; —; `classicReportTemplate[identification.type] = namedColumn` and `classicReportTemplate[rowTemplate2.template] is present`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `classicReportTemplate[identification.type] = namedColumn` and `classicReportTemplate[rowTemplate2.template] is present` and `classicReportTemplate[rowTemplate2.conditionType] = plsqlExpression`;

### rowTemplate3

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = namedColumn`;
- `conditionType` — `<STRING>`; —; No; —; `<enum:[plsqlExpression:"Use Based on PL/SQL Expression", evenRowNos:"Use for Even Numbered Rows", oddRowNos:"Use for Odd Numbered Rows"]>`; —; `classicReportTemplate[identification.type] = namedColumn` and `classicReportTemplate[rowTemplate3.template] is present`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `classicReportTemplate[identification.type] = namedColumn` and `classicReportTemplate[rowTemplate3.template] is present` and `classicReportTemplate[rowTemplate3.conditionType] = plsqlExpression`;

### rowTemplate4

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = namedColumn`;
- `conditionType` — `<STRING>`; —; No; —; `<enum:[plsqlExpression:"Use Based on PL/SQL Expression", evenRowNos:"Use for Even Numbered Rows", oddRowNos:"Use for Odd Numbered Rows"]>`; —; `classicReportTemplate[identification.type] = namedColumn` and `classicReportTemplate[rowTemplate4.template] is present`;
- `plsqlExpression` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=plsql, maxLength=4000; `classicReportTemplate[identification.type] = namedColumn` and `classicReportTemplate[rowTemplate4.template] is present` and `classicReportTemplate[rowTemplate4.conditionType] = plsqlExpression`;

### rowTemplates

- `afterEachRow` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; `classicReportTemplate[identification.type] = genericColumns`;

### rowHighlighting

- `checkedRow` — `<STRING>`; —; No; —; —; maxLength=255; `classicReportTemplate[identification.type] = genericColumns`;
- `currentRow` — `<STRING>`; —; No; —; —; maxLength=255; `classicReportTemplate[identification.type] = genericColumns`;

### pagination

- `template` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `nextPage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `previousPage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `nextSet` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;
- `previousSet` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### javaScript

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;
- `executeWhenPageLoads` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript, maxLength=4000; —;

### css

- `fileUrls` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=4000; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `identifier` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `translatable` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### subscription

- `master` — `<@classicReportTemplate>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@classicReportTemplate>`; —; No; —; `<enum:[@/8842.262/universal-theme/alerts, @/8842.262/universal-theme/badge-list, @/8842.262/universal-theme/cards, @/8842.262/universal-theme/comments, @/8842.262/universal-theme/content-row, @/8842.262/universal-theme/contextual-info, @/8842.262/universal-theme/media-list, @/8842.262/universal-theme/search-results, @/8842.262/universal-theme/standard, @/8842.262/universal-theme/timeline, @/8842.262/universal-theme/value-attribute-pairs-column, @/8842.262/universal-theme/value-attribute-pairs-row]>`; —; `?`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
