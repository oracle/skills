# `apex.debug`

Source module: `images/libraries/apex/debug.js`. Generated from documented JSDoc entries at `origin/release-26.1` (c7510cf46e).

This namespace stores all debug functions of Oracle APEX.

## Public namespaced APIs

### `apex.debug.error(arguments: ...*)`

Log an error message.

**Parameters**

- `arguments` (...*): Any number of parameters which will be logged to the console.

**Example**

```js
apex.debug.error( "Update Failed" );
```

### `apex.debug.getLevel()`

Method that returns the debug log level.

**Returns** `number`: Logging level as an integer 1 to 9, or 0 to indicate debug logging is turned off.

**Example**

```js
apex.debug.log( "Level=", apex.debug.getLevel() );
```

### `apex.debug.info(arguments: ...*)`

Log an informational message.

**Parameters**

- `arguments` (...*): Any number of parameters which will be logged to the console.

**Example**

```js
apex.debug.info( "Command successful" );
```

### `apex.debug.log(arguments: ...*)`

Log a message.

**Parameters**

- `arguments` (...*): Any number of parameters which will be logged to the console.

**Example**

```js
apex.debug.log( "Level=", apex.debug.getLevel() );
```

### `apex.debug.message(pLevel: number, arguments: ...*)`

Log a message at the given debug log level.

**Parameters**

- `pLevel` (number): A number from 1 to 9, where level 1 is most important, and level 9 is least important. Can be one of the apex.debug.LOG_LEVEL constants. Any other value such as 0 will turn off debug logging.
- `arguments` (...*): Any number of parameters which will be logged to the console.

**Example**

```js
apex.debug.message( 7, "Testing" );
```

### `apex.debug.setLevel(pLevel: number)`

Method that sets the debug log level.

**Parameters**

- `pLevel` (number): A number from 1 to 9, where level 1 is most important, and level 9 is least important. Can be one of the LOG_LEVEL constants. Any other value such as 0 will turn off debug logging.

**Example**

```js
apex.debug.setLevel( apex.debug.LOG_LEVEL.APP_TRACE );
```

### `apex.debug.trace(arguments: ...*)`

Log a trace message.

**Parameters**

- `arguments` (...*): Any number of parameters which will be logged to the console.

**Example**

```js
apex.debug.trace( "Got click event: ", event );
```

### `apex.debug.warn(arguments: ...*)`

Log a warning message.

**Parameters**

- `arguments` (...*): Any number of parameters which will be logged to the console.

**Example**

```js
apex.debug.warn( "Empty string ignored" );
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.1 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aexjs/).
