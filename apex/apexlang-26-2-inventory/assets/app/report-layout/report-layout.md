# reportLayout

- componentType: `reportLayout`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/report-layouts/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a name to identify the report layout when associating it with a report query or report region. Saved report layouts appear under Shared Components.; Yes; —; —; maxLength=4000; —;
- `type` — `<STRING>`; —; Yes; `rtf`; `<enum:[xslGeneric:"Generic Columns (XSL-FO)", rtf:"Named Columns (RTF)", xsl:"Named Columns (XSL-FO)", docx:"Named Columns (DOCX)", xlsx:"Named Columns (XLSX)", pptx:"Named Columns (PPTX)", html:"Named Columns (HTML)", markdown:"Named Columns (Markdown)", csv:"Named Columns (CSV)", txt:"Named Columns (TXT)", odt:"Named Columns (Open Document Text)", ods:"Named Columns (Open Document Spreadsheet)", odp:"Named Columns (Open Document Presentation)"]>`; —; —;

### file

- `fileName` — `<STRING>`; —; Yes; —; —; maxLength=255; `reportLayout[identification.type] != rtf` and `reportLayout[identification.type] != xsl` and `reportLayout[identification.type] != xslGeneric`;
- `mimeType` — `<STRING>`; —; Yes; —; —; maxLength=255; `reportLayout[identification.type] != rtf` and `reportLayout[identification.type] != xsl` and `reportLayout[identification.type] != xslGeneric`;
- `content` — `<BLOB>`; —; Yes; —; —; —; `reportLayout[identification.type] != rtf` and `reportLayout[identification.type] != xsl` and `reportLayout[identification.type] != xslGeneric`;

### dataLoop

- `name` — `<STRING>`; —; No; —; —; maxLength=255; `reportLayout[identification.type] != rtf` and `reportLayout[identification.type] != xsl` and `reportLayout[identification.type] != xslGeneric`;

### templates

- `page` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none; `reportLayout[identification.type] = rtf [explicit]` or `reportLayout[identification.type] = xsl [explicit]` or `reportLayout[identification.type] = xslGeneric [explicit]`;
- `columnHeading` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `reportLayout[identification.type] = xslGeneric [explicit]`;
- `column` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `reportLayout[identification.type] = xslGeneric [explicit]`;
- `columnWidth` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `reportLayout[identification.type] = xslGeneric [explicit]`;

### advanced

- `staticId` — `<STRING>`; Static ID for this report layout. The static ID is used when referencing the report layout in API Calls.; Yes; —; —; declarationIdentifier, maxLength=500, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### subscription

- `master` — `<@reportLayout>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
