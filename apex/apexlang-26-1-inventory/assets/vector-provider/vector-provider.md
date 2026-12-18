# vectorProvider

- componentType: `vectorProvider`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/vector-providers/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; —; `<enum:[databaseOnnxModel:"Database ONNX Model", genAIService:"Generative AI Service", customPlsql:"Custom PL/SQL"]>`; —; —;

### localEmbedding

- `owner` — `<STRING>`; —; No; —; —; —; `vectorProvider[identification.type] = databaseOnnxModel`;
- `modelName` — `<STRING>`; —; Yes; —; —; —; `vectorProvider[identification.type] = databaseOnnxModel`;
- `function` — `<STRING>`; —; Yes; —; —; maxLength=255; `vectorProvider[identification.type] = customPlsql`;

### genAIService

- `provider` — `<STRING>`; —; Yes; —; `<enum:[ociGenAI:"OCI Generative AI", openai:"OpenAI", cohere:"Cohere", googleGemini:"Google Gemini", genericOpenaiApiCompatible:"Generic (OpenAI API Compatible)"]>`; —; `vectorProvider[identification.type] = genAIService`;
- `modelName` — `<STRING>`; —; Conditional; —; —; maxLength=255, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"89890015","hasToExist":true,"type":"NOT_EQUALS","value":"OCI_GENAI"}]}; `vectorProvider[identification.type] = genAIService`;

### endpointUrl

- `url` — `<STRING>`; —; Yes; —; —; maxLength=4000; `vectorProvider[identification.type] = genAIService`;

### authentication

- `credentials` — `<@webCredential>`; —; Yes; —; —; lovType=COMPONENT; `vectorProvider[identification.type] = genAIService`;

### additionalData

- `httpHeaders` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `vectorProvider[identification.type] = genAIService`;
- `attributes` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `vectorProvider[identification.type] = genAIService` and `vectorProvider[genAIService.provider] = ociGenAI`;

### advanced

- `maxTokens` — `<INTEGER>`; —; No; —; —; —; —;
- `serverTimeout` — `<INTEGER>`; —; No; —; —; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
