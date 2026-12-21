# aiAgent

- componentType: `aiAgent`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/ai-agents/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;

### genAI

- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; —;
- `systemPrompt` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; —;
- `welcomeMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=html; —;

### responseFormat

- `type` — `<STRING>`; —; Yes; `text`; `<enum:[text:"Text", jsonObject:"JSON Object"]>`; —; —;
- `jsonSchema` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=json; `aiAgent[responseFormat.type] = jsonObject [explicit]`;

### advanced

- `temperature` — `<NUMBER>`; —; No; —; —; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### subscription

- `master` — `<@aiAgent>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
