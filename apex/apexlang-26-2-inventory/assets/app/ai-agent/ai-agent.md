# aiAgent

- componentType: `aiAgent`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/ai-agents/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a name of the AI Agent.; Yes; —; —; maxLength=255; —;

### genAI

- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; —;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; —;
- `welcomeMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### responseFormat

- `type` — `<STRING>`; —; Yes; `text`; `<enum:[text:"Text", jsonObject:"JSON Object"]>`; —; —;
- `jsonSchema` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=json; `aiAgent[responseFormat.type] = jsonObject [explicit]`;

### advanced

- `reasoningEffort` — `<STRING>`; —; No; —; `<enum:[none:"None (Provider specific)", minimal:"Minimal (Provider specific)", low:"Low", medium:"Medium", high:"High", xhigh:"Extra High (Provider specific)", max:"Maximum (Provider specific)"]>`; —; —;
- `temperature` — `<NUMBER>`; —; No; —; —; —; —;
- `staticId` — `<STRING>`; Use the Static ID to reference the AI Agent in API Calls.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### subscription

- `master` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
