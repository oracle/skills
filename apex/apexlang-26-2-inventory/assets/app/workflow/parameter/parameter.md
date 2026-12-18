# parameter

- componentType: `parameter`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255, textCase=UPPER, metadataValidation=`{"regExp":"^[^\t]+$","error":{"en":"Value cannot contain a tab character."}}`; —;

### label

- `label` — `<STRING>`; An end-user friendly name of the workflow parameter.; Yes; —; —; maxLength=4000; —;

### parameter

- `dataType` — `<STRING>`; —; Yes; `varchar2`; `<enum:[varchar2:"VARCHAR2", timestamp:"TIMESTAMP", timestampWithLocalTimeZone:"TIMESTAMP WITH LOCAL TIME ZONE", timestampWithTimeZone:"TIMESTAMP WITH TIME ZONE", number:"NUMBER", boolean:"BOOLEAN", clob:"CLOB"]>`; maxLength=128; —;
- `direction` — `<STRING>`; The direction of the parameter as defined within the Workflow.; Yes; `in`; `<enum:[in:"In", out:"Out", inOut:"In/Out"]>`; —; —;

### validation

- `required` — `<BOOLEAN>`; —; Yes; `false`; —; —; `parameter[parameter.direction] = in [explicit]` or `parameter[parameter.direction] = inOut [explicit]`;

### default

- `value` — `<STRING>`; Default value of this parameter.; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `parameter[parameter.direction] = in [explicit]` or `parameter[parameter.direction] = inOut [explicit]`;

### displayFormatMasks

- `sessionStateFormatMask` — `<STRING>`; —; No; —; —; maxLength=255; `parameter[parameter.dataType] = number [explicit]` or `parameter[parameter.dataType] = timestamp [explicit]` or `parameter[parameter.dataType] = timestampWithTimeZone [explicit]` or `parameter[parameter.dataType] = timestampWithLocalTimeZone [explicit]`;
- `trueValue` — `<STRING>`; —; No; —; —; maxLength=10; `parameter[parameter.dataType] = boolean [explicit]`;
- `falseValue` — `<STRING>`; —; No; —; —; maxLength=10; `parameter[parameter.dataType] = boolean [explicit]`;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
