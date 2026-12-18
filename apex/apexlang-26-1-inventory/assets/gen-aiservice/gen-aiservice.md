# genAIService

- componentType: `genAIService`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/generative-ai-services/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `provider` — `<STRING>`; —; Yes; —; `<enum:[ociGenAI:"OCI Generative AI", openai:"OpenAI", cohere:"Cohere", googleGemini:"Google Gemini", genericOpenaiApiCompatible:"Generic (OpenAI API Compatible)"]>`; —; —;

### endpointUrl

- `url` — `<STRING>`; —; Yes; —; —; maxLength=4000; —;

### authentication

- `credentials` — `<@webCredential>`; —; Conditional; —; —; lovType=COMPONENT, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"89890001","hasToExist":true,"type":"NOT_EQUALS","value":"GENERIC_OPENAI"}]}; —;

### additionalData

- `httpHeaders` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `attributes` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### appBuilder

- `usedByAppBuilder` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `defaultForNewApps` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### advanced

- `modelName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `maxTokens` — `<INTEGER>`; —; No; —; —; —; —;
- `serverTimeout` — `<INTEGER>`; —; No; —; —; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
