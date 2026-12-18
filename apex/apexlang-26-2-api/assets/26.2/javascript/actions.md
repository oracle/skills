# `apex.actions`

Source module: `images/libraries/apex/actions.js`. Generated from documented JSDoc entries at `origin/release-26.2` (c343ad76cd).

The apex.actions namespace contains global functions related to the Oracle APEX actions facility.

## Public namespaced APIs

### `apex.actions.createContext(pTypeName: string, pContext: Element)`

Create a new actions interface object that is scoped to the given DOM element context.

**Parameters**

- `pTypeName` (string): Type name of the actions context.
- `pContext` (Element): DOM element context that actions are scoped within.

**Returns** `actions`: The actions interface object that was created.

**Example**

```js
var log1 = apex.actions.createContext( "logger", $("#myLogger")[0] );
```

### `apex.actions.findContext(pTypeName?: string, pContext: Element)`

Return the actions interface for a given context.

**Parameters**

- `pTypeName` (string), optional: The type name of the actions context.
- `pContext` (Element): DOM element context that actions are scoped within.

**Returns** `actions`: The actions interface or undefined if there is no actions defined for pContext.

**Example**

```js
var log1 = apex.actions.findContext( "logger", $("#myLogger")[0] );
```

### `apex.actions.getContextsForType()`

Return an array of all the actions context instances for a given type.

**Returns** `actions[]`: An array of action instances.

**Example**

```js
var loggers = apex.actions.getContextsForType( "logger" );
```

### `apex.actions.getContextTypes()`

Return an array of all the actions context type names.

**Returns** `string[]`: An array of context type names.

**Example**

```js
var i, j, types, type, contexts;
types = apex.actions.getContextTypes();
for ( i = 0; i < types.length; i++ ) { // for each context type
    type = types[i];
    contexts = apex.actions.getContextsForType( type );
    for ( j = 0; j < contexts.length; j++ ) { // for each context instance
        console.log("Action context type: " + type + " [" + j + "]. Actions: " + contexts[j].list().length );
    }
}
```

### `apex.actions.getKeyCaps()`

Returns the current key caps.

**Returns** `Object`

### `apex.actions.removeContext(pTypeName: string, pContext: Element)`

Remove an actions context that was created with apex.actions.createContext.

**Parameters**

- `pTypeName` (string): Type name of the actions context to remove.
- `pContext` (Element): DOM element context that actions are scoped within.

**Example**

```js
apex.actions.removeContext( "logger", $("#myLogger")[0] );
```

### `apex.actions.setKeyCaps(pKeyCaps: Object|null)`

Different types of keyboards for different types of operating systems or different languages can have different symbols printed on the keys.

**Parameters**

- `pKeyCaps` (Object|null): An object that maps the shortcutName key name such as "Ctrl" or "A" to the desired word or character. Pass in null to clear all the key cap mappings.

**Example**

```js
apex.actions.setKeyCaps( {
   "/": "Minus",
   "Quote": "{",
   "Minus": "?"
} );
```

### `apex.actions.shortcutSupport(pShortcutType?: string)`

Get or set the type of shortcut key support.

**Parameters**

- `pShortcutType` (string), optional: One of "off", "single", "sequence". If not specified the current value is returned.

**Returns** `string|undefined`: When no arguments are given returns the current setting otherwise returns nothing.

**Example**

```js
apex.actions.shortcutSupport();
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.2 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.2/aexjs/).
