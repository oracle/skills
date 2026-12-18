# `apex.event`

Source module: `images/libraries/apex/event.js`. Generated from documented JSDoc entries at `origin/release-26.1` (c7510cf46e).

This namespace is used to store all event related functions of Oracle APEX.

## Public namespaced APIs

### `apex.event.trigger(pSelector: jQuery, pEvent: string, pData?: string|Array|Object)`

Function used to trigger events, return value defines if the event should be cancelled.

**Parameters**

- `pSelector` (jQuery): Selector for the element upon which the event will be triggered
- `pEvent` (string): The name of the event
- `pData` (string|Array|Object), optional: Optional additional parameters to pass along to the event handler

**Returns** `boolean`: true if the event is cancelled.

**Example**

```js
lCancelEvent = apex.event.trigger('#myLink', 'click', ['apples','pears']);
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.1 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aexjs/).
