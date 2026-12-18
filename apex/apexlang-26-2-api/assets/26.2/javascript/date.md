# `apex.date`

Source module: `images/libraries/apex/date.js`. Generated from documented JSDoc entries at `origin/release-26.2` (c343ad76cd).

The apex.date namespace contains Oracle APEX functions related to date operations.

## Public namespaced APIs

### `apex.date.add(pDate?: Date, pAmount: number, pUnit?: string)`

Add a certain amount of time to an existing date.

**Parameters**

- `pDate` (Date), optional: A date object
- `pAmount` (number): The amount to add
- `pUnit` (string), optional: The unit to use - apex.date.UNIT constant

**Returns** `Date`: The modified date object

**Example**

```js
var myDate = new Date( "2021-06-20" );
myDate = apex.date.add( myDate, 2, apex.date.UNIT.DAY );
// myDate is now "2021-06-21"
```

### `apex.date.clone(pDate: Date)`

Return the cloned instance of a given date object.

**Parameters**

- `pDate` (Date): A date object

**Returns** `Date`: The cloned date object

**Example**

```js
var myDate = new Date();
var clonedDate = apex.date.clone( myDate );
```

### `apex.date.dayOfWeek(pDate?: Date)`

Return the day number of week of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `number`: The day number

**Example**

```js
var weekDay = apex.date.dayOfWeek( myDate );
```

### `apex.date.daysInMonth(pDate?: Date)`

Return the day count of a month of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `number`: The days count

**Example**

```js
var dayCount = apex.date.daysInMonth( myDate );
```

### `apex.date.endOfDay(pDate?: Date)`

Return the end date of a day of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `Date`: The end date of a day

**Example**

```js
var dayEndDate = apex.date.endOfDay( myDate );
// output: "2021-JUN-29 23:59:59" (as date object)
```

### `apex.date.firstOfMonth(pDate?: Date)`

Return a new date object for the first day a month of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `Date`: The first day as date

**Example**

```js
var firstDayDate = apex.date.firstOfMonth( myDate );
// output: "2021-JUN-01" (as date object)
```

### `apex.date.format(pDate?: Date, pFormat?: string, pLocale?: string)`

Return the formatted string of a date with a given (Oracle compatible) format mask.

**Parameters**

- `pDate` (Date), optional: A date object
- `pFormat` (string), optional: The format mask
- `pLocale` (string), optional: The locale

**Returns** `string`: The formatted date string

**Example**

```js
var dateString = apex.date.format( myDate, "YYYY-MM-DD HH24:MI" );
// output: "2021-06-29 15:30"
var dateString = apex.date.format( myDate, "Day, DD Month YYYY" );
// output: "Wednesday, 29 June 2021"
var dateString = apex.date.format( myDate, "Day, DD Month YYYY", "de" );
// output: "Mittwoch, 29 Juni 2021"
```

### `apex.date.getDayOfYear(pDate?: Date)`

Return the day number of a year of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `number`: The day number

**Example**

```js
var dayNumber = apex.date.getDayOfYear( myDate );
```

### `apex.date.isAfter(pDate1: Date, pDate2: Date, pUnit?: string)`

Return true if the first date object is after the second date. pUnit controls the precision of the comparison.

**Parameters**

- `pDate1` (Date): A date object
- `pDate2` (Date): A date object
- `pUnit` (string), optional: The unit to use - apex.date.UNIT constant

**Returns** `boolean`: is the date after

**Example**

```js
var isDateAfter = apex.date.isAfter( myDate1, myDate2, apex.date.UNIT.SECOND );
```

### `apex.date.isBefore(pDate1: Date, pDate2: Date, pUnit?: string)`

Return true if the first date object is before the second date. pUnit controls the precision of the comparison.

**Parameters**

- `pDate1` (Date): A date object
- `pDate2` (Date): A date object
- `pUnit` (string), optional: The unit to use - apex.date.UNIT constant

**Returns** `boolean`: is the date before

**Example**

```js
var isDateBefore = apex.date.isBefore( myDate1, myDate2, apex.date.UNIT.SECOND );
```

### `apex.date.isBetween(pDate1: Date, pDate2: Date, pDate3: Date, pUnit?: string)`

Return true if the first date object is between the second date and the third date. pUnit controls the precision of the comparison.

**Parameters**

- `pDate1` (Date): A date object
- `pDate2` (Date): A date object
- `pDate3` (Date): A date object
- `pUnit` (string), optional: The unit to use - apex.date.UNIT constant

**Returns** `boolean`: is the date between

**Example**

```js
var isDateBetween = apex.date.isBetween( myDate1, myDate2, myDate3, apex.date.UNIT.SECOND );
```

### `apex.date.isLeapYear(pDate?: Date)`

Return true if a given date object is within a leap year.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `boolean`: is a leap year

**Example**

```js
var isLeapYear = apex.date.isLeapYear( myDate );
```

### `apex.date.ISOWeek(pDate?: Date)`

Return the ISO-8601 week number of the year of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `number`: The week number

**Example**

```js
var weekNumber = apex.date.ISOWeek( myDate );
```

### `apex.date.isSame(pDate1: Date, pDate2: Date, pUnit?: string)`

Return true if the first date object is the same as the second date. pUnit controls the precision of the comparison.

**Parameters**

- `pDate1` (Date): A date object
- `pDate2` (Date): A date object
- `pUnit` (string), optional: The unit to use - apex.date.UNIT constant

**Returns** `boolean`: is the date same

**Example**

```js
var isDateSame = apex.date.isSame( myDate1, myDate2, apex.date.UNIT.SECOND );
```

### `apex.date.isSameOrAfter(pDate1: Date, pDate2: Date, pUnit?: string)`

Return true if the first date object is the same or after the second date. pUnit controls the precision of the comparison.

**Parameters**

- `pDate1` (Date): A date object
- `pDate2` (Date): A date object
- `pUnit` (string), optional: The unit to use - apex.date.UNIT constant

**Returns** `boolean`: is the date same/after

**Example**

```js
var isDateSameAfter = apex.date.isSameOrAfter( myDate1, myDate2, apex.date.UNIT.SECOND );
```

### `apex.date.isSameOrBefore(pDate1: Date, pDate2: Date, pUnit?: string)`

Return true if the first date object is the same or before the second date. pUnit controls the precision of the comparison.

**Parameters**

- `pDate1` (Date): A date object
- `pDate2` (Date): A date object
- `pUnit` (string), optional: The unit to use - apex.date.UNIT constant

**Returns** `boolean`: is the date same/before

**Example**

```js
var isDateSameBefore = apex.date.isSameOrBefore( myDate1, myDate2, apex.date.UNIT.SECOND );
```

### `apex.date.isValid(pDate: Date)`

Return true if a given object is a valid date object.

**Parameters**

- `pDate` (Date): A date object

**Returns** `boolean`: is it a valid date

**Example**

```js
var isDateValid = apex.date.isValid( myDate );
```

### `apex.date.isValidString(pDateString: string)`

Return true if a given string can parse into a date object.

**Parameters**

- `pDateString` (string): A date string

**Returns** `boolean`: is it a valid date

**Example**

```js
var isDateValid = apex.date.isValidString( "2021-06-29 15:30" );
```

### `apex.date.lastOfMonth(pDate?: Date)`

Return a new date object for the last day of a month of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `Date`: The last day as date

**Example**

```js
var lastDayDate = apex.date.lastOfMonth( myDate );
// output: "2021-JUN-30" (as date object)
```

### `apex.date.max(pDates?: ...date)`

Return the maximum date of given date object arguments.

**Parameters**

- `pDates` (...date), optional: ] Multiple date objects as arguments

**Returns** `Date`: The max date object

**Example**

```js
var maxDate = apex.date.max( myDate1, myDate2, myDate3 );
```

### `apex.date.min(pDates?: ...date)`

Return the minimum date of given date object arguments.

**Parameters**

- `pDates` (...date), optional: ] Multiple date objects as arguments

**Returns** `Date`: The min date object

**Example**

```js
var minDate = apex.date.min( myDate1, myDate2, myDate3 );
```

### `apex.date.monthsBetween(pDate1: Date, pDate2: Date)`

Return the count of months between 2 date objects.

**Parameters**

- `pDate1` (Date): A date object
- `pDate2` (Date): A date object

**Returns** `number`: The month count

**Example**

```js
var months = apex.date.monthsBetween( myDate1, myDate2 );
```

### `apex.date.parse(pDateString: string, pFormat?: string)`

Return the parsed date object of a given date string and a (Oracle compatible) format mask.

**Parameters**

- `pDateString` (string): A formatted date string
- `pFormat` (string), optional: The format mask

**Returns** `Date`: The date object

**Example**

```js
var date = apex.date.parse( "2021-06-29 15:30", "YYYY-MM-DD HH24:MI" );
var date = apex.date.parse( "2021-JUN-29 08:30 am", "YYYY-MON-DD HH12:MI AM" );
```

### `apex.date.secondsPastMidnight(pDate?: Date)`

Return the seconds past midnight of day of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `number`: seconds past midnight

**Example**

```js
var seconds = apex.date.secondsPastMidnight( myDate );
```

### `apex.date.setDayOfYear(pDate?: Date, pDay: number)`

Set the day number of a year of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object
- `pDay` (number): The day number

**Returns** `Date`: The date object

**Example**

```js
var myDate = new Date();
apex.date.setDayOfYear( myDate, 126 );
```

### `apex.date.since(pDate?: string, pShort?: boolean)`

Return the relative date in words of a given date object This is the client side counterpart of the PL/SQL function APEX_UTIL.GET_SINCE .

**Parameters**

- `pDate` (string), optional: A date object
- `pShort` (boolean), optional: Whether to return a short version of relative date

**Returns** `string`: The formatted date string

**Example**

```js
var sinceString = apex.date.since( myDate );
// output: "2 days from now" or "30 minutes ago"
var sinceString = apex.date.since( myDate, true );
// output: "In 1.1y" or "30m"
```

### `apex.date.startOfDay(pDate?: Date)`

Return the start date of a day of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `Date`: The start date of a day

**Example**

```js
var dayStartDate = apex.date.startOfDay( myDate );
// output: "2021-JUN-29 24:00:00" (as date object)
```

### `apex.date.subtract(pDate?: Date, pAmount: number, pUnit?: string)`

Subtract a certain amount of time of an existing date.

**Parameters**

- `pDate` (Date), optional: A date object
- `pAmount` (number): The amount to subtract
- `pUnit` (string), optional: The unit to use - apex.date.UNIT constant

**Returns** `Date`: The modified date object

**Example**

```js
var myDate = new Date( "2021-06-20" )
myDate = apex.date.subtract( myDate, 2, apex.date.UNIT.DAY );
// myDate is now "2021-06-19"
```

### `apex.date.toISOString(pDate?: Date)`

Return the ISO format string (ISO 8601) without timezone information of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `string`: The formatted date string

**Example**

```js
var isoFormat = apex.date.toISOString( myDate );
// output: "2021-06-15T14:30:00"
```

### `apex.date.weekOfMonth(pDate?: Date)`

Return the week number of a month of a given date object.

**Parameters**

- `pDate` (Date), optional: A date object

**Returns** `number`: The week number

**Example**

```js
var weekNumber = apex.date.weekOfMonth( myDate );
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.2 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.2/aexjs/).
