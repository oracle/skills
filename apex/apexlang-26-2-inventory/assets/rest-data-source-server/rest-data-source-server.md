# restDataSourceServer

- componentType: `restDataSourceServer`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `workspace-components/rest-data-source-servers/<filename>.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Enter a descriptive name for this REST Data Source Server.; Yes; —; —; maxLength=255; —;

### endpointUrl

- `url` — `<STRING>`; Enter the endpoint URL for this REST Data Source Server.; Yes; —; —; maxLength=4000; —;

### dynamicConfig

- `plsqlCode` — `<STRING>`; A procedure which configures the Endpoint URL at runtime can be defined here.; No; —; —; multiline, fenceLanguage=plsql, maxLength=32000; —;
- `procedureName` — `<STRING>`; Enter the name of a procedure which configures the Endpoint URL at runtime. This can be a stored procedure or a procedure defined in item PL/SQL Code. The code below is for an application that implements multi-tenancy and supports different variations of Endpoint URL for the tenants. It changes the domain name in the URL, depending on the customer (Example URLs: https://cust-01.example.com, https://cust-02.example.com): ; No; —; —; maxLength=255; —;

### advanced

- `staticId` — `<STRING>`; Use the Static ID to reference the REST Data Source Server in API Calls. Static IDs are also used to identify an existing REST Data Source Server when the application is being exported and imported to another workspace.; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `promptOnInstall` — `<BOOLEAN>`; Choose whether prompts for this REST Data Source Server should be displayed when the application is being imported on another Application Express instance.; Yes; `false`; —; —; —;
- `httpsHostName` — `<STRING>`; The host name to be matched against the common name (CN) of the remote server's certificate for an HTTPS request. It can also be a domain name like *.example.com. If NULL, the host name in the given URL will be used.; No; —; —; maxLength=500; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
