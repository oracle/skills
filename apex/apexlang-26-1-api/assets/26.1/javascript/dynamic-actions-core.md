# `apex.da`

Source module: `images/libraries/apex/dynamic_actions_core.js`. Generated from documented JSDoc entries at `origin/release-26.1` (c7510cf46e).

This namespace holds all Dynamic Action functions in Oracle APEX, useful for Dynamic Action plug-in developers.

## Public namespaced APIs

### `apex.da.cancel()`

For Dynamic Action plug-in developers, call this function to stop execution of the remaining actions in a dynamic action without indicating there was an error.

**Example**

```js
var self = this;
setTimeout( function() {
    if ( someCondition() ) {
        apex.da.cancel(); // don't process any more actions
    } else {
        doSomething();
    }
    apex.da.resume( self.resumeCallback, false );
}, 800 );
```

### `apex.da.handleAjaxErrors(pjqXHR: object, pTextStatus: string, pErrorThrown: string, pResumeCallback: function)`

For Dynamic Action plug-in developers that write plug-ins that perform Ajax calls, call this function when an Ajax error occurs.

**Parameters**

- `pjqXHR` (object): The jqXHR object passed directly from the apex.server error callback.
- `pTextStatus` (string): The text status of the error, passed directly from the apex.server error callback.
- `pErrorThrown` (string): Text describing the actual error, passed directly from the apex.server error callback.
- `pResumeCallback` (function): Reference to callback function available from the this.resumeCallback property, handles resuming execution of the dynamic action.

### `apex.da.resume(pCallback: function, pErrorOccurred: boolean)`

For Dynamic Action plug-in developers that write plug-ins that perform Ajax calls, call this function to resume execution of the actions in a dynamic action.

**Parameters**

- `pCallback` (function): Callback function; see the API contract for when it runs and its arguments.
- `pErrorOccurred` (boolean): Indicate to the framework whether an error has occurred. If an error has occurred and the action's Stop Execution on Error attribute is checked, execution of the dynamic action will be stopped.

**Example**

```js
apex.da.resume( this.resumeCallback, false );
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.1 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aexjs/).
