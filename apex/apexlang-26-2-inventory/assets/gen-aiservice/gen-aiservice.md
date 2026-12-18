# genAIService

- componentType: `genAIService`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/generative-ai-services/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a descriptive name for this Generative AI Service.; Yes; —; —; maxLength=255; —;
- `provider` — `<STRING>`; —; Yes; —; `<enum:[ociGenAI:"OCI Generative AI", openai:"OpenAI", cohere:"Cohere", googleGemini:"Google Gemini", anthropicClaude:"Anthropic Claude", mistralAi:"Mistral AI", ollama:"Ollama", genericOpenaiApiCompatible:"Generic (OpenAI API Compatible)"]>`; —; —;

### ociGenAI

- `compartmentId` — `<STRING>`; —; Yes; —; —; maxLength=255; `genAIService[identification.provider] = ociGenAI`;
- `servingMode` — `<STRING>`; —; Yes; —; `<enum:[onDemand:"On-Demand", dedicated:"Dedicated"]>`; —; `genAIService[identification.provider] = ociGenAI`;
- `endpointId` — `<STRING>`; —; Yes; —; —; maxLength=255; `genAIService[identification.provider] = ociGenAI` and `genAIService[ociGenAI.servingMode] = dedicated`;
- `projectId` — `<STRING>`; —; Yes; —; —; maxLength=255; `genAIService[identification.provider] = ociGenAI` and `genAIService[advanced.providerApi] = responses`;

### endpointUrl

- `url` — `<STRING>`; Enter the endpoint URL for this Generative AI Service.; Yes; —; —; maxLength=4000; —;

### authentication

- `credentials` — `<@webCredential>`; —; Conditional; —; —; lovType=COMPONENT, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"89890001","hasToExist":true,"type":"NOT_IN_LIST","values":["GENERIC_OPENAI","OLLAMA"]}]}; —;

### additionalData

- `httpHeaders` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `attributes` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### appBuilder

- `usedByAppBuilder` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `defaultForNewApps` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### advanced

- `modelName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `maxTokens` — `<INTEGER>`; Enter the maximum number of AI Tokens per rolling 24 hour period that Oracle APEX can use for this Generative AI Service. Please note that not every Generative AI Service supports token usage information, so it might be possible that &PRODUCT_NAME can't enforce this limit.; No; —; —; —; —;
- `serverTimeout` — `<INTEGER>`; Defines the transfer timeout for communicating with the Generative AI Service in seconds.; No; —; —; —; —;
- `staticId` — `<STRING>`; Use the Static ID to reference the Generative AI Service in API Calls. Static IDs are also used to identify an existing Generative AI Service when the application is being exported and imported to another workspace.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `providerApi` — `<STRING>`; —; Yes; —; `<enum:[responses:"Responses", generic:"Generic", interactions:"Interactions", chatCompletions:"Chat Completions", generateText:"Generate Text"]>`; deprecatedValues=chatCompletions, generateText; `genAIService[identification.provider] = openai` or `genAIService[identification.provider] = genericOpenaiApiCompatible` or `genAIService[identification.provider] = ollama` or `genAIService[identification.provider] = ociGenAI` or `genAIService[identification.provider] = googleGemini`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
