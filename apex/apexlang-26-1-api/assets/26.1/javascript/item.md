# `apex.item`

Source module: `images/libraries/apex/item.js`. Generated from documented JSDoc entries at `origin/release-26.1` (c7510cf46e).

The apex.item namespace contains global functions related to Oracle APEX items.

## Public namespaced APIs

### `apex.item(pItemId: Element|string)`

Return an item interface that is used to access item related methods and properties.

**Parameters**

- `pItemId` (Element|string): The item name. This is also the id of the main DOM element associated with the item. For backward compatibility this can also be the main item DOM Element. Passing in an element is deprecated and the id/name should be used instead.

**Returns** `item`: The item interface for the given item name. If there is no such item on the page the returned item interface node property will be false.

### `apex.item.addAttachHandler(pHandler: function)`

This function is only for item plug-in developers.

**Parameters**

- `pHandler` (function): pHandler( pContext$ ) . A function provided by the plug-in that will initialize all item instances of the plug-in type. The function receives a jQuery object that is the context in which the item(s) can be found.

**Example**

```js
const mySuperInputPrototype = {
    type: "MY_SUPER_INPUT",
    // other item interface methods ...
};
function attachMySuperInput( pContext$ ) {
   $( "input.mySuperInput", pContext$ ).each( function() {
       var myItem$ = $(this);
       // Do what is needed to initialize the plug-in myItem$ element.
       apex.item.create( this.id, mySuperInputPrototype );
   } );
}
apex.item.addAttachHandler( attachMySuperInput );
```

### `apex.item.create(pItemId: Element|string, pItemImpl: object|function)`

This function is only for item plug-in developers.

**Parameters**

- `pItemId` (Element|string): The item name. This is also the id of the main DOM element associated with the item. For backward compatibility this can also be the main item DOM Element. Passing in an element is deprecated and the id/name should be used instead.
- `pItemImpl` (object|function): An object with properties that provide any functions needed to customize the Oracle APEX item instance behavior. All the properties of this object are copied to the item interface so it is possible to add additional methods or properties to it. The item interface has default implementations for each of its methods that are appropriate for many page items…
- `pItemImpl.addValue` (function): function(value, displayValue) Specify a function for adding a value to the item, where the item supports multiple values. This is called by the item#addValue method which has no default behavior for adding a value. Currently there is no client-side functionality of Oracle APEX dependent on this. Note: Even if this function is defined, the default handling…
- `pItemImpl.afterModify` (function): function() Specify a function that is called after an item is modified. This is useful, for example as some frameworks need to be notified if widgets are modified, for example their value has been set, or they have been disabled in order to keep both the native and enhanced controls in sync. This callback provides the hook to do so. Note: This callback is…
- `pItemImpl.delayLoading` (boolean): Specify if the item needs to delay APEX page loading. There are many places in the APEX framework where client-side logic is run after the page has finished loading, for example Dynamic Actions set to 'Fire on Initialization', or code defined in the page level attribute 'Execute when Page Loads'. If an item takes longer to initialize (for example if it…
- `pItemImpl.disable` (function): function() Specify a function for disabling the item, which overrides the default item#disable behavior. The default behavior sets the disabled property of the item node to true. Providing this override could be useful for example where the item consists of compound elements which also need disabling, or if the item is based on a widget that already has…
- `pItemImpl.displayValueFor` (function): function(value, [state]):string Specify a function that returns a string display value that corresponds to the given value. This overrides the default behavior of the item#displayValueFor method. The default behavior supports a standard select element and conceals the value of password inputs.
- `pItemImpl.enable` (function): function() Specify a function for enabling the item, which overrides the default item#enable behavior. The default behavior sets the disabled property of the item node to false. Providing this override could be useful for example where the item consists of compound elements which also need enabling, or if the item is based on a widget that already has its…
- `pItemImpl.getValidationMessage` (function): function():string Specify a function to return the validation message, which overrides the default item#getValidationMessage behavior. This function is not needed if the item implementation uses the native HTML validation API such as setCustomValidity .
- `pItemImpl.getValidity` (function): function():ValidityState Specify a function that returns a validity state object, which overrides the default item#getValidity behavior. The returned object must at a minimum have the Boolean valid property. It may include any of the properties defined for the HTML5 ValidityState object. The default implementation returns the validity object of the item…
- `pItemImpl.getValue` (function): function():string Specify a function for getting the item's value, which overrides the default item#getValue behavior. The default behavior handles the standard HTML form elements. Ensuring the item returns its value correctly means certain item related client-side functionality of Oracle APEX still works, for example in Dynamic Actions to evaluate a When…
- `pItemImpl.hide` (function): function() Specify a function for hiding the item, which overrides the default item#hide behavior. This could be useful for example where the item consists of compound elements which also need hiding, or if the item is based on a widget that already has its own hide method that you want to reuse. Ensuring the item can hide correctly means certain item…
- `pItemImpl.isChanged` (function): function():Boolean Specify a function that returns true if the current value of the item has changed and false otherwise, which overrides the default item#isChanged behavior. This function allows the Warn on Unsaved Changes feature to work. The default implementation uses built-in functionality of HTML form elements to detect changes. If this function does…
- `pItemImpl.isDisabled` (function): function():Boolean Specify a function that returns true if the item is disabled and false otherwise, which overrides the default item#isDisabled behavior. Ensuring the item returns its value correctly means certain item related client-side functionality of Oracle APEX still works, for example client-side validation and Interactive Grid.
- `pItemImpl.item_type` (string): A string that identifies the type of the item.
- `pItemImpl.getPopupSelector` (function): function():string Specify a function that returns a CSS selector that locates the popup used by the item. Any plug-in item type that uses a popup (a div added near the end of the document that is positioned near the input item and floating above it) needs to provide a CSS selector that locates the top level element of the popup. This allows the item type…
- `pItemImpl.loadingIndicator` (function): function(loadingIndicator$):jQuery Specify a function that normalizes how the item's loading indicator is displayed during a partial page refresh of the item. This function must pass the pLoadingIndicator$ parameter as the first parameter, which contains a jQuery object with a reference to the DOM element for the loading indicator. The function then adds…
- `pItemImpl.nullValue` (string): Specify a value to be used to determine if the item is null. This is used when the item supports definition of a List of Values, where a developer can define a Null Return Value for the item and where the default item handling needs to know this in order to assert if the item is null or empty. This can be done by following these steps: From the Render…
- `pItemImpl.refresh` (function): function() Specify a function to refresh the item. This is called by the item#refresh method. The default behavior triggers event "apexrefresh" for legacy plug-in items.
- `pItemImpl.reinit` (function): function(value, display):function Specify a function to initialize an item's value when it is reused in a new context. This is only called for column items every time a new record is being edited. The default behaviour calls item#setValue and suppresses the change event. Items that support cascading LOVs should implement this function to first set the…
- `pItemImpl.removeValue` (function): function(value) Specify a function for removing a value from the item, where the item supports multiple values. This is called by the item#removeValue method which has no default behavior for removing a value. Currently there is no client-side functionality of Oracle APEX dependent on this. Note: Even if this function is defined, the default handling…
- `pItemImpl.setFocusTo` (Element|string|function): Specify the element to receive focus when focus is set to the item using the item#setFocus method. This can be defined as either a jQuery selector, jQuery object or DOM Element which identifies the DOM element, or a no argument function that returns a jQuery object referencing the element. This can be useful when the item consists of compound elements, and…
- `pItemImpl.setStyleTo` (Element|string|function): Specify the element to receive style, when style is set to the item using the item#setStyle method. This can be defined as either a jQuery selector, jQuery object or DOM Element which identifies the DOM element(s), or a no argument function that returns a jQuery object referencing the element(s). This is useful when the item consists of compound elements,…
- `pItemImpl.setValue` (function): function(value, displayValue, suppressChangeEvent) Specify a function for setting the item's value, which overrides the default item#setValue behavior. The default behavior handles the standard HTML form elements. Ensuring the item can set its value correctly means certain item related client-side functionality of Oracle APEX still works, for example when…
- `pItemImpl.show` (function): function() Specify a function for showing the item, which overrides the default item#show behavior. This is useful for example where the item consists of compound elements which also need showing, or if the item is based on a widget that already has its own show method that you want to reuse. Ensuring the item can show correctly means certain item related…
- `pItemImpl.storageType` (string): A string that identifies how multiple values are stored and sent to the server. Only applies to items that support multiple values. This does not change how values are returned by item#getValue. Supported types are "separated" and "json-array". When storageType is "separated" then separator property is required.
- `pItemImpl.separator` (string): A string that is used to separate multiple values.

**Returns** `object`: Returns a jQuery Deferred object when delayLoading is set to true. The jQuery deferred object must be resolved in order for the APEX page load to complete. If delayLoading is set to false (the default), then nothing is returned.

**Example**

```js
var lDeferred = apex.item.create( "P100_COMPANY_NAME", {
    // provide other callback functions as needed
    delayLoading: true
});
// At some point later in the code when the item has finished its initialization, resolve the deferred object
lDeferred.resolve();
```

### `apex.item.isItem(pItemId: string)`

This function returns true if and only if there is a DOM element with id equal to pItemId that has had an item interface created for it with apex.item.create.

**Parameters**

- `pItemId` (string): Item id.

**Returns** `boolean`: true if there is an element with the given id that supports the item interface.

**Example**

```js
if ( apex.item.isItem( someId ) ) {
    apex.item( someId ).hide();
}
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.1 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aexjs/).
