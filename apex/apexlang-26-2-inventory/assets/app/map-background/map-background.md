# mapBackground

- componentType: `mapBackground`
- identifierRequired: true
- identifierProperty: `staticId`
- filePath: `shared-components/map-backgrounds.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Display Name for this Map Background.; Yes; —; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; `vector`; `<enum:[raster:"Raster XYZ Tile Layer", vector:"Vector Tile Layer", ogcWms:"OGC WMS"]>`; —; —;
- `url` — `<STRING>`; —; Yes; —; —; —; —;
- `attribution` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; `mapBackground[identification.type] = raster [explicit]` or `mapBackground[identification.type] = ogcWms [explicit]`;
- `apiKey` — `<STRING>`; —; No; —; `<enum:[staticValue:"Static Value", webCredential:"Web Credential"]>`; —; —;
- `staticValue` — `<STRING>`; —; Yes; —; —; —; `mapBackground[identification.apiKey] = staticValue`;
- `webCredential` — `<@webCredential>`; —; Yes; —; —; lovType=COMPONENT; `mapBackground[identification.apiKey] = webCredential`;
- `httpHeaders` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none; —;

### advanced

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;
- `minZoomLevel` — `<NUMBER>`; —; No; —; —; —; —;
- `maxZoomLevel` — `<NUMBER>`; —; No; —; —; —; —;

### subscription

- `master` — `<@mapBackground>`; —; No; —; —; lovType=COMPONENT; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
