# workflow

- componentType: `workflow`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/workflows/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Name of this workflow.; Yes; —; —; maxLength=255; —;
- `title` — `<STRING>`; User friendly title of this workflow.; Yes; —; —; maxLength=255; —;

### advanced

- `staticId` — `<STRING>`; Static ID for this workflow. The static ID is used when manually executing the workflow with the APEX_WORKFLOW package (APEX_WORKFLOW.CREATE_WORKFLOW).; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
