# reportQuery

- componentType: `reportQuery`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/report-queries.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### output

- `fileName` — `<STRING>`; —; Yes; —; —; maxLength=4000; —;
- `format` — `<STRING>`; —; Yes; `pdf`; `<enum:[pdf:"PDF", word:"Word", excel:"Excel", html:"HTML", xml:"XML"]>`; —; `app[reportPrinting.type] = useInstanceSettings [explicit]` or `app[reportPrinting.type] = remote [explicit]`;
- `format` — `<STRING>`; —; Yes; `pdf`; `<enum:[pdf:"PDF", word:"Word", excel:"Excel", html:"HTML", powerpoint:"Powerpoint", markdown:"Markdown", csv:"CSV", openDocumentText:"Open Document Text", openDocumentSpreadsheet:"Open Document Spreadsheet", openDocumentPresentation:"Open Document Presentation"]>`; —; `app[reportPrinting.type] = remote [explicit]`;
- `formatItem` — `<STRING>`; —; No; —; —; maxLength=255, textCase=UPPER; `app[reportPrinting.type] = remote [explicit]` and `reportQuery[output.format] is absent` or `?`;
- `layout` — `<@reportLayout>`; —; No; —; —; lovType=COMPONENT; —;
- `viewFileAs` — `<STRING>`; —; Yes; `attachment`; `<enum:[attachment:"Attachment", inline:"Inline"]>`; —; —;

### sessionState

- `include` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `items` — `<STRING>`; —; No; —; —; acceptsArray, maxLength=2000, textCase=UPPER; `reportQuery[sessionState.include] = true [explicit]`;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
