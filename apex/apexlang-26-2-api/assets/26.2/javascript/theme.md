# `apex.theme`

Source module: `images/libraries/apex/theme.js`. Generated from documented JSDoc entries at `origin/release-26.2` (c343ad76cd).

The apex.theme namespace contains functions useful for theme developers or that work closely with theme related functionality.

## Public namespaced APIs

### `apex.theme.closeRegion(pRegion: string|jQuery)`

Close a region that supports being opened such as an inline dialog, inline popup, or collapsible region.

**Parameters**

- `pRegion` (string|jQuery): The region to close. Either the region HTML DOM id string or a jQuery object.

**Returns** `jQuery`: The jQuery object of the region.

**Example**

```js
apex.theme.closeRegion( "myDialog" );
```

### `apex.theme.mq(pMediaQuery: string)`

Test a media query.

**Parameters**

- `pMediaQuery` (string): The media query to test. For example: (min-width: 400px)

**Returns** `boolean`: true if the media query matches.

**Example**

```js
apex.jQuery( window ).on( "apexwindowresized", function() {
    if ( apex.theme.mq( "(min-width: 640px)" ) ) {
        console.log( "Window resized, and viewport is at least 640px wide" );
    }
} );
```

### `apex.theme.openRegion(pRegion: string|jQuery)`

Open a region that supports being opened such as an inline dialog, inline popup, or collapsible region.

**Parameters**

- `pRegion` (string|jQuery): The region to open. Either the region HTML DOM id string or a jQuery object.

**Returns** `jQuery`: The jQuery object of the region.

**Example**

```js
apex.theme.openRegion( "myDialog" );
```

### `apex.theme.popupFieldHelp(pItemId: string|Object, pSessionId?: string, pUrl?: string)`

Display a standard item help dialog.

**Parameters**

- `pItemId` (string|Object): item id to display help for or an object with properties helpText , and title . When an object is given the other parameters are ignored.
- `pSessionId` (string), optional: Current session id
- `pUrl` (string), optional: Override to specify the URL to use to fetch the help content. It should not include the p_output_format param. This is an advanced parameter that is normally not needed.

**Example**

```js
apex.theme.popupFieldHelp( {title: "Custom Help", helpText: "Some helpful text"} );
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.2 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.2/aexjs/).
