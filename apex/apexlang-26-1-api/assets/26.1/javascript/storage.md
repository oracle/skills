# `apex.storage`

Source module: `images/libraries/apex/storage.js`. Generated from documented JSDoc entries at `origin/release-26.1` (c7510cf46e).

The apex.storage namespace contains all functions related browser storage features such as cookies and session storage.

## Public namespaced APIs

### `apex.storage.getCookie(pName: string)`

Returns the value of the specified cookie.

**Parameters**

- `pName` (string): The name of the cookie.

**Returns** `string`: The string value of the cookie.

**Example**

```js
var value = apex.storage.getCookie( "TEST" );
```

### `apex.storage.getScopedLocalStorage(options: Object)`

Returns a thin wrapper around the localStorage object that scopes all keys to a prefix defined by the options parameter.

**Parameters**

- `options` (Object): An object used to define the scope of the local storage. This defines the storage key prefix used by the localStorage wrapper object.
- `options.prefix` (string), optional: A static prefix string to add to all keys. The default is an empty string.
- `options.useAppId` (boolean), optional: Whether the application id will be included in the key. The default is true.
- `options.usePageId` (boolean), optional: Whether the application page id will be included in the key. The default is false.
- `options.regionId` (string), optional: An additional string to identify a region or other part of a page. The default is an empty string.

**Returns** `localStorage`: A localStorage wrapper object.

**Example**

```js
var myStorage,
    setting1;
if ( apex.storage.hasLocalStorageSupport() ) {
  myStorage = apex.storage.getScopedLocalStorage({ prefix: "Acme" });
  myStorage.setItem( "setting1", "on" );
  setting1 = myStorage.getItem( "setting1" );
}
```

### `apex.storage.getScopedSessionStorage(options: Object)`

Returns a thin wrapper around the sessionStorage object that scopes all keys to a prefix defined by the options parameter.

**Parameters**

- `options` (Object): An object used to define the scope of the session storage. This defines the storage key prefix used by the sessionStorage wrapper object.
- `options.prefix` (string), optional: A static prefix string to add to all keys. The default is an empty string.
- `options.useAppId` (boolean), optional: Whether the application id will be included in the key. The default is true.
- `options.usePageId` (boolean), optional: Whether the application page id will be included in the key. The default is false.
- `options.regionId` (string), optional: An additional string to identify a region or other part of a page. The default is an empty string.

**Returns** `sessionStorage`: A sessionStorage wrapper object.

**Example**

```js
var myStorage,
    setting1;
if ( apex.storage.hasSessionStorageSupport() ) {
  myStorage = apex.storage.getScopedSessionStorage({ prefix: "Acme" });
  myStorage.setItem( "setting1", "on" );
  setting1 = myStorage.getItem( "setting1" );
}
```

### `apex.storage.hasLocalStorageSupport()`

Returns true if the browser supports the local storage API and false otherwise.

**Returns** `boolean`: true if the browser supports the local storage API and false otherwise.

**Example**

```js
var myStorage;
if ( apex.storage.hasLocalStorageSupport() ) {
  myStorage = apex.storage.getScopedLocalStorage({ prefix: "Acme" });
  myStorage.setItem( "setting1", "on" );
}
```

### `apex.storage.hasSessionStorageSupport()`

Returns true if the browser supports the session storage API and false otherwise.

**Returns** `boolean`: true if the browser supports the session storage API and false otherwise.

**Example**

```js
var myStorage;
if ( apex.storage.hasSessionStorageSupport() ) {
  myStorage = apex.storage.getScopedSessionStorage({ prefix: "Acme" });
  myStorage.setItem( "setting1", "on" );
}
```

### `apex.storage.setCookie(pName: string, pValue: String)`

Sets a cookie to the specified value.

**Parameters**

- `pName` (string): The name of the cookie.
- `pValue` (String): The value to set the cookie to.

**Example**

```js
apex.storage.setCookie( "TEST", "APEX" );
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.1 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aexjs/).
