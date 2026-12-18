# file

- componentType: `file`
- identifierRequired: true
- identifierProperty: `fileName`
- filePath: `shared-components/plugins/#plugin_type#/#identifier2##theme_static_id#/static-files.apx`
- appliesWhen: `plugin[identification.type] = region` or `plugin[identification.type] = dynamicAction` or `plugin[identification.type] = item` or `plugin[identification.type] = templateComponent` or `plugin[identification.type] = genAITool` and `plugin[aiTool.executionLocation] = clientSide`

## Properties

### file (direct group)

- `fileName` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `content` — `<BLOB>`; —; No; —; —; —; —;
- `mimeType` — `<STRING>`; —; Yes; —; —; maxLength=255; —;
- `charSet` — `<STRING>`; —; No; —; `<enum:[iso-8859-6:"Arabic ISO-8859-6", windows-1256:"Arabic Windows 1256", big5:"Chinese Big5", gbk:"Chinese GBK", iso-8859-5:"Cyrillic ISO-8859-5", koi8-r:"Cyrillic KOI8-R", koi8-u:"Cyrillic KOI8-U", windows-1251:"Cyrillic Windows 1251", iso-8859-2:"Eastern European ISO-8859-2", windows-1250:"Eastern European Windows 1250", iso-8859-7:"Greek ISO-8859-7", windows-1253:"Greek Windows 1253", iso-8859-8-i:"Hebrew ISO-8859-8-i", windows-1255:"Hebrew Windows 1255", euc-jp:"Japanese EUC", shift-jis:"Japanese Shift JIS", euc-kr:"Korean EUC", iso-8859-4:"Northern European ISO-8859-4", windows-1257:"Northern European Windows 1257", iso-8859-3:"Southern European ISO-8859-3", tis-620:"Thai TIS-620", iso-8859-9:"Turkish ISO-8859-9", windows-1254:"Turkish Windows 1254", us-ascii:"US-ASCII", utf-16be:"Unicode UTF-16 Big Endian", utf-16le:"Unicode UTF-16 Little Endian", utf-8:"Unicode UTF-8", windows-1258:"Vietnamese Windows 1258", iso-8859-1:"Western European ISO-8859-1", windows-1252:"Western European Windows 1252"]>`; maxLength=128; —;
