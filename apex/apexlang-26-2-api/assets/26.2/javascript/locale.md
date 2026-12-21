# `apex.locale`

Source module: `images/libraries/apex/locale.js`. Generated from documented JSDoc entries at `origin/release-26.2` (c343ad76cd).

The apex.locale namespace contains Oracle APEX functions related to formatting numbers and dates according to a specific locale.

## Public namespaced APIs

### `apex.locale.formatCompactNumber(pValue: number, pOptions?: object)`

Formats the given number in a compact, locale specific way.

**Parameters**

- `pValue` (number): The number value to be formatted.
- `pOptions` (object), optional: An options object that affect the way the number is formatted. All properties optional.
- `pOptions.maximumFractionDigits` (number): The maximum number of digits to display after the decimal point. Default 2.
- `pOptions.minimumFractionDigits` (number): The minimum number of digits to display after the decimal point. Default 0.
- `pOptions.minimumIntegerDigits` (number): The minimum number of integer digits to display before the decimal point. Default 1.
- `pOptions.roundingMode` (string): One of 'DEFAULT', 'HALF_UP', 'HALF_DOWN', 'HALF_EVEN', 'UP', 'DOWN', 'CEILING', 'FLOOR'. The default is "DEFAULT".
- `pOptions.separators` (string): The characters to use for the decimal and group separator. The default is to use the appropriate locale specific characters.
- `pOptions.separators.decimal` (string): The decimal separator character.
- `pOptions.separators.group` (string): The group separator character.
- `pOptions.useGrouping` (boolean): If true use locale specific rules to separate digits into groups. The default is true.

**Returns** `string`: The compact formatted number.

**Example**

```js
var largeNumber = 123456789.12;
var formattedNumber = apex.locale.formatCompactNumber( largeNumber );
// In the US English locale this will display: "The number is: 123.46M"
apex.message.alert( "The number is: " + formattedNumber, function() {
     // do something after message is shown if needed
} );
```

### `apex.locale.formatNumber(pValue: number, pFormat?: string, pOptions?: object)`

Formats a number using a database format model similar to the SQL TO_CHAR( number ) function.

**Parameters**

- `pValue` (number): The number to format.
- `pFormat` (string), optional: The database format model. The format elements RN, TM, and EEEE are not supported. If the format is not given the number is returned as a string with only the decimal separator replaced with the locale specific decimal separator.
- `pOptions` (object), optional: Options to override default locale settings. All properties optional.
- `pOptions.NLS_NUMERIC_CHARACTERS` (string): A string where the first letter is the decimal separator and the second letter is the group separator
- `pOptions.NLS_CURRENCY` (string): The local currency string.
- `pOptions.NLS_DUAL_CURRENCY` (string): The dual currency string.
- `pOptions.NLS_ISO_CURRENCY` (string): The ISO currency string. Note: This option differs from the corresponding database parameter. It is the ISO currency string such as "CAD" rather than the territory name such as "CANADA".

**Returns** `string`: The formatted number.

**Example**

```js
var formattedNumber = apex.locale.formatNumber( 1234.569, "FML999G999G999G999G990D00" );
// In the US English locale this will display: "The cost is: $1,234.57"
apex.message.alert( "The cost is: " + formattedNumber, function() {
     // do something after message is shown if needed
} );
```

### `apex.locale.getAbbrevDayNames()`

Return the database abbreviated day names as an array.

**Returns** `array`: Array of abbreviated day names. For example ["Sun","Mon","Tue","Wed",...,"Sat"]

### `apex.locale.getAbbrevMonthNames()`

Return the database abbreviated month names as an array.

**Returns** `array`: Array of abbreviated month names. For example ["Jan","Feb","Mar", ..., "Dec"]

### `apex.locale.getCurrency()`

Return the database locale specific currency symbol.

**Returns** `string`

### `apex.locale.getDateFormat()`

Return the database defined date format mask.

**Returns** `string`: Date format mask. For example "YYYY/MM/DD" or "DD.MM.YYYY"

### `apex.locale.getDayNames()`

Return the database day names as an array.

**Returns** `array`: Array of day names. For example ["Sunday","Monday","Tuesday","Wednesday", ...,"Saturday"]

### `apex.locale.getDecimalSeparator()`

Return the database locale specific decimal separator for numeric values.

**Returns** `string`: The decimal separator. For example "." (US) or "," (Germany).

### `apex.locale.getDLDateFormat()`

Return the database defined DL date format mask.

**Returns** `string`: DL Date format mask. For example "fmDay, Month fmdd, yyyy" or "fmDay, dd. Month yyyy"

### `apex.locale.getDSDateFormat()`

Return the database defined DS date format mask.

**Returns** `string`: DS Date format mask. For example "fmMM/DD/RRRR" or "DD.MM.RRRR"

### `apex.locale.getDualCurrency()`

Return the database locale specific dual currency symbol.

**Returns** `string`

### `apex.locale.getGroupSeparator()`

Return the database locale specific group separator for numeric values.

**Returns** `string`: The group separator. For example "," (US) or "." (Germany).

### `apex.locale.getISOCurrency()`

Return the database locale specific ISO currency string.

**Returns** `string`

### `apex.locale.getLanguage()`

Return the current language locale.

**Returns** `string`: current language. For example "en", "de", "en-US", ...

### `apex.locale.getMonthNames()`

Return the database month names as an array.

**Returns** `array`: Array of month names. For example ["January","February","March", ...,"December"]

### `apex.locale.resourcesLoaded(pCallback?: function)`

Used to determine if the resources needed by some of the apex.locale functions have been loaded.

**Parameters**

- `pCallback` (function), optional: Callback function; see the API contract for when it runs and its arguments.

**Returns** `Promise`: A promise object. The promise is resolved when the resources have been loaded.

**Example**

```js
apex.locale.resourcesLoaded( function() {
    var formattedNumber = apex.locale.formatCompactNumber( 123456789.12 );
    // In the US English locale this will log: "The number is: 123.46M"
    console.log( "The number is: " + formattedNumber );
} );
```

### `apex.locale.toNumber(pValue: string, pFormat?: string)`

Convert the given string value into a number.

**Parameters**

- `pValue` (string): The potentially formatted or partially formatted number string to convert.
- `pFormat` (string), optional: The optional expected format of the value to convert. This is a database format model. The format elements V, RN, TM, and EEEE are not supported and will be ignored.

**Returns** `number`: the converted number or NaN if pValue cannot be converted to a number

**Example**

```js
var number = apex.locale.toNumber( "1,234.56" );
number = apex.locale.toNumber( "$1,234.56", "FML999G999G990D00" );
number = apex.locale.toNumber( "$1234.56", "FML999G999G990D00" );
// number is 1234.56
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.2 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.2/aexjs/).
