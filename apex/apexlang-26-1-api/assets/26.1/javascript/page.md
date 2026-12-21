# `apex.page`

Source module: `images/libraries/apex/page.js`. Generated from documented JSDoc entries at `origin/release-26.1` (c7510cf46e).

This namespace is used for all client-side page related functions of Oracle APEX.

## Public namespaced APIs

### `apex.page.cancelWarnOnUnsavedChanges()`

Call to remove the handler that checks for unsaved changes.

**Example**

```js
apex.jQuery( "#custom-cancel-button" ).on( "click", function() {
    apex.page.cancelWarnOnUnsavedChanges();
    apex.navigation.redirect( someUrl );
} );
```

### `apex.page.confirm(pMessage?: string, pOptions?: ?string|Object)`

Displays a confirmation dialog showing a message, pMessage, and depending on the user's choice, submits the page or cancels submitting.

**Parameters**

- `pMessage` (string), optional: Message text.
- `pOptions` (?string|Object), optional: If this is a string, it will be used to set the REQUEST value. If this is null or omitted, the page will be submitted with no REQUEST value. If this is an object, you can define the following properties:
- `pOptions.request` (string), optional: The REQUEST value. For the confirm function the default is "Delete".
- `pOptions.set` (Object), optional: An object containing name/value pairs of items to set on the page prior to submission. The object properties are page item names and the item value is set to the property value. The default is to not set any page items.
- `pOptions.showWait` (boolean), optional: If true, a 'Wait Indicator' spinner is displayed, which can be useful when running long page operations. The default is false.
- `pOptions.submitIfEnter` (Event), optional: This option is not useful for the confirm function.
- `pOptions.reloadOnSubmit` (string), optional: Override the reload on submit setting of the page. Set to one of the following: "A" (always) or "S" (success)
- `pOptions.ignoreChange` (boolean), optional: If true (the default) and the warnOnUnsavedChanges feature is enabled, no warning will be given if there are changes. If false and the warnOnUnsavedChanges feature is enabled and there are changes, a warning will be given. If warnOnUnsavedChanges feature is disabled, there is never a warning. Set this to false if the submit will not actually save the data.
- `pOptions.validate` (boolean), optional: If true, check the validity of page items and models before submitting the page. If anything is not valid then show an alert dialog and don't submit the page. The default is false.

**Example**

```js
apex.page.confirm( "Delete Department", 'DELETE' );
```

### `apex.page.isChanged()`

Return true if any page items or APEX models on this page have changed since last being sent to the server.

**Returns** `boolean`: true if there are any changes, otherwise false.

**Example**

```js
if ( apex.page.isChanged() ) {
    // do something when the page has changed
}
```

### `apex.page.submit(pOptions?: ?string|Object)`

This function submits the page.

**Parameters**

- `pOptions` (?string|Object), optional: If this is a string, it will be used to set the REQUEST value. If this is null, the page will be submitted with no REQUEST value. If this is an object, you can define the following properties:
- `pOptions.request` (string), optional: The REQUEST value. For a submit function the default is null.
- `pOptions.set` (Object), optional: An object containing name/value pairs of items to set on the page prior to submission. The object properties are page item names and the item value is set to the property value. The default is to not set any page items.
- `pOptions.showWait` (boolean), optional: If true, a 'Wait Indicator' spinner is displayed, which can be useful when running long page operations. The wait indicator is created using apex.widget.waitPopup. The default is false. Note: When the page is submitted with ajax (controlled with the page attribute Reload on Submit = Only for Success) a progress spinner may still be shown as part of the…
- `pOptions.submitIfEnter` (Event), optional: If you only want to submit when the ENTER key has been pressed, call apex.page.submit in the keydown or keypress event handler and pass the event object in this parameter.
- `pOptions.reloadOnSubmit` (string), optional: Override the reload on submit setting of the page. Set to one of the following: "A" (always) or "S" (success)
- `pOptions.ignoreChange` (boolean), optional: If true (the default) and the warnOnUnsavedChanges feature is enabled, no warning will be given if there are changes. If false and the warnOnUnsavedChanges feature is enabled and there are changes there will be a warning. If warnOnUnsavedChanges feature is disabled there is never a warning. Set this to false if the submit will not actually save the data.
- `pOptions.validate` (boolean), optional: If true, check the validity of page items and models before submitting the page. If anything is not valid then show an alert dialog and don't submit the page. The default is false.

**Returns** `boolean|undefined`: If the submitIfEnter option is specified, a Boolean value is returned. If the ENTER key is not pressed, true is returned and if the ENTER key is pressed, false is returned. If submitIfEnter is not specified, undefined is returned.

**Example**

```js
apex.page.submit( "DELETE" );
```

### `apex.page.validate(pLocation?: string|string[])`

Check if any page items or submittable APEX models on the page are invalid.

**Parameters**

- `pLocation` (string|string[]), optional: Optional location of where to display messages. See apex.message.showErrors location option for details. Default is ["inline", "page"]

**Returns** `boolean`: true if page is valid, otherwise false.

**Example**

```js
apex.jQuery( "#checkButton" ).on( "click", function() {
    if ( !apex.page.validate() ) {
        alert("Please correct errors");
    }
} );
```

### `apex.page.warnOnUnsavedChanges(pMessage?: string, pExtraIsChanged?: function)`

Initialize a handler that checks for unsaved changes anytime the page is about to unload.

**Parameters**

- `pMessage` (string), optional: Message text.
- `pExtraIsChanged` (function), optional: Optional additional function to be called, checking if there are any unsaved changes. It should return true if there are unsaved changes, and false otherwise. It is only called if there are no changes to any models or page items. This is useful if there are non-standard state-full inputs on the page that are not APEX items and do not keep their state in an…

**Example**

```js
apex.page.warnOnUnsavedChanges( "The employee record has been changed" );
```

### `apex.replaceResetPagination()`

This function is an alias for apex.page.submit.

### `apex.replaceResetPagination()`

This function is an alias for apex.page.confirm.


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.1 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aexjs/).
