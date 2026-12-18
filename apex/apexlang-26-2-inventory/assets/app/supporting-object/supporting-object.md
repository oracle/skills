# supportingObject

- componentType: `supportingObject`
- identifierRequired: false
- filePath: `supporting-objects/supporting-objects.apx`

## Properties

### prerequisites

- `freeSpace` — `<INTEGER>`; —; No; —; —; —; —;
- `systemPrivileges` — `<STRING>`; —; No; —; `<enum:[createDatabaseLink:"CREATE DATABASE LINK", createMaterializedView:"CREATE MATERIALIZED VIEW", createProcedure:"CREATE PROCEDURE", createSequence:"CREATE SEQUENCE", createSynonym:"CREATE SYNONYM", createTable:"CREATE TABLE", createTrigger:"CREATE TRIGGER", createType:"CREATE TYPE ", createView:"CREATE VIEW"]>`; acceptsArray; —;

### installation

- `objectNames` — `<STRING>`; —; No; —; —; acceptsArray, multiline, fenceLanguage=none; —;

### installationMessages

- `welcome` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `confirmation` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `installSuccess` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `installFailure` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### upgrade

- `upgradeWhenSqlQuery` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=sql; —;

### upgradeMessages

- `welcome` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `confirmation` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `success` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `failure` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### deinstall

- `script` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; —;

### deinstallationMessages

- `confirmation` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `postDeinstall` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### messages

- `license` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `validations` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `appSubstitutions` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `buildOptions` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `includeInAppExport` — `<STRING>`; —; Yes; `true`; `<enum:[true:"Yes", false:"No", autoInstall:"Yes and Install on Import Automatically"]>`; —; —;
