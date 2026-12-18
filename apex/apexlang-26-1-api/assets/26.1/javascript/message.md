# `apex.message`

Source module: `images/libraries/apex/message.js`. Generated from documented JSDoc entries at `origin/release-26.1` (c7510cf46e).

The apex.message namespace is used to handle client-side display and management of messages in Oracle APEX.

## Public namespaced APIs

### `apex.message.addVisibilityCheck(pFunction: function)`

In order to navigate to items (page items or column items) that have an error (or anything else that can be in an error state), the error item must be visible before it is focused.

**Parameters**

- `pFunction` (function): A function that is called with an element ID. The function should ensure that the element is visible if the element is managed or controlled by the region type that added the function.

**Example**

```js
// For example let's assume we have a Region plug-in type called 'Expander', that can show or hide its contents
// and can contain page items. For purposes of example, this plug-in adds an 't-Expander' class to its region
// element and also has an 'expand' method available, to expand its contents. This region should register a
// visibility check function as follows:
apex.message.addVisibilityCheck( function( id ) {
    var lExpander$ = $( "#" + id ).closest( ".t-Expander" );
    // Check if parent element of the element passed is an 'expander' region
    if ( lExpander$.hasClass( "t-Expander" ) ) {
        // If so, expander region must show its contents
        lExpander$.expander( "expand" );
    }
});
```

### `apex.message.alert(pMessage: string, pCallback: function, pOptions?: object)`

Displays an alert dialog with the given message and OK button.

**Parameters**

- `pMessage` (string): Message text.
- `pCallback` (function): Callback function; see the API contract for when it runs and its arguments.
- `pOptions` (object), optional: Extra dialog options
- `pOptions.title` (string), optional: The dialog title. By default, no title will be shown.
- `pOptions.style` (string), optional: The dialog style. Options include: "information", "warning", "danger", or "success". The style will set a dialog icon and visual styling. By default, no special styling is applied.
- `pOptions.dialogClasses` (string), optional: CSS classes to be applied to the dialog container
- `pOptions.iconClasses` (string), optional: CSS classes which control the dialog icon. This icon will override the default icon set by pOptions.style
- `pOptions.okLabel` (string), optional: Label of the OK button. By default, the value of the APEX.DIALOG.OK text message is used
- `pOptions.okLabelKey` (string), optional: The message key to look up the localized message to display for okLabel

**Example**

```js
// Displays an alert 'Load complete.', then after the dialog closes executes the 'afterLoad()' function.
apex.message.alert( "Load complete.", function(){
    afterLoad();
});
```

### `apex.message.ariaAlertMessage(pMessage: string)`

Emits ARIA live assertive alert message for screen reader users.

**Parameters**

- `pMessage` (string): Message text.

**Example**

```js
apex.message.ariaAlertMessage( "Load complete" );
```

### `apex.message.ariaMessage(pMessage: string)`

Emits ARIA live polite message for screen reader users.

**Parameters**

- `pMessage` (string): Message text.

**Example**

```js
apex.message.ariaMessage( "Loading" );
```

### `apex.message.clearErrors()`

This function clears all the errors currently displayed on the page.

**Example**

```js
apex.message.clearErrors();
```

### `apex.message.confirm(pMessage: string, pCallback: function, pOptions?: object)`

Displays a confirmation dialog with the given message and OK and Cancel buttons.

**Parameters**

- `pMessage` (string): Message text.
- `pCallback` (function): Callback function; see the API contract for when it runs and its arguments.
- `pOptions` (object), optional: Extra dialog options
- `pOptions.title` (string), optional: The dialog title. By default, no title will be shown.
- `pOptions.style` (string), optional: The dialog style. Options include: "information", "warning", "danger", or "success". The style will set a dialog icon and visual styling. By default, no special styling is applied.
- `pOptions.dialogClasses` (string), optional: CSS classes to be applied to the dialog container
- `pOptions.iconClasses` (string), optional: CSS classes which control the dialog icon. This icon will override the default icon set by pOptions.style
- `pOptions.cancelLabel` (string), optional: Label of the cancel button. By default, the value of the APEX.DIALOG.CANCEL text message is used
- `pOptions.cancelLabelKey` (string), optional: The message key to lookup the localized message to display for cancelLabel
- `pOptions.confirmLabel` (string), optional: Label of the confirm button. By default, the value of the APEX.DIALOG.OK text message is used
- `pOptions.confirmLabelKey` (string), optional: The message key to lookup the localized message to display for confirmLabel

**Example**

```js
// Displays a confirmation message 'Are you sure?'
// If OK is pressed executes the 'deleteIt()' function
apex.message.confirm( "Are you sure?", function( okPressed ) {
    if( okPressed ) {
        deleteIt();
    }
} );
```

### `apex.message.hidePageSuccess()`

Hides the page-level success message.

**Example**

```js
// Hides the page-level success message.
apex.message.hidePageSuccess();
```

### `apex.message.setDismissPreferences(pOptions: Object)`

Allows the theme or app to influence the auto-dismiss behavior of application success messages.

**Parameters**

- `pOptions` (Object): An object that contains the following properties:
- `pOptions.dismissPageSuccess` (boolean): Use this boolean to allow app users to opt in or out of the auto-dismiss behavior. If set to false, success messages will not be dismissed automatically. If set to true, success messages will be dismissed automatically.
- `pOptions.dismissPageSuccessDuration` (number): Set the amount of time to delay before dismissing the success message. The default duration is 5000 milliseconds. Duration is ignored if dismissPageSuccess is false.

**Example**

```js
apex.message.setDismissPreferences( {
    dismissPageSuccess: true,
    dismissPageSuccessDuration: 10000  // 10 second duration
} );
```

### `apex.message.setThemeHooks(pOptions: Object)`

Allows a theme to influence some behavior offered by the apex.message API.

**Parameters**

- `pOptions` (Object): An object that contains the following properties:
- `pOptions.beforeShow` (function): Callback function that will be called prior to the default show page notification functionality. Optionally return false from the callback to completely override default show functionality. Callback passes the following parameters: pMsgType: Identifies the message type. Use apex.message.TYPE to identify whether showing an error or success message.…
- `pOptions.beforeHide` (function): Callback function that will be called prior to the default hide page notification functionality. Optionally return false from the callback to completely override default hide functionality. Callback passes the following parameters: pMsgType: Identifies the message type. Use apex.message.TYPE to identify whether showing an error or success message.…
- `pOptions.closeNotificationSelector` (string): jQuery selector to identify the close buttons in notifications, defaults to that used by Universal Theme ("button.t-Button-closeAlert"). May be required by custom themes if you still want to have APEX handle the hide logic, and where messaging contains a close notification button with a different class.
- `pOptions.pageErrorsContainerSelector` (string): jQuery selector to identify the HTML element used to display the errors, defaults to that used by Universal Theme ("#t_Alert_Notification"). May be required by custom themes if you still want to have APEX to focus the error region after the page level errors are displayed.
- `pOptions.successMessageContainerSelector` (string): jQuery selector to identify the HTML element used to display the success messages on the page, defaults to that used by Universal Theme ("#t_Alert_Success"). May be required by custom themes if you still want APEX to handle dismissing success messages automatically.

**Example**

```js
apex.message.setThemeHooks({
    beforeShow: function( pMsgType, pElement$ ){
        if ( pMsgType === apex.message.TYPE.SUCCESS ) {
            pElement$.addClass( "animate-msg" );
        }
    },
    beforeHide: function( pMsgType, pElement$ ){
        if ( pMsgType === apex.message.TYPE.SUCCESS ) {
            pElement$.removeClass( "animate-msg" );
        }
    }
});
```

### `apex.message.showErrors(pErrors: Object|Object[])`

This function displays all errors on the apex.message error stack.

**Parameters**

- `pErrors` (Object|Object[]): Error data.
- `pErrors.type` (string): Must pass "error". Other notification types are reserved for future use.
- `pErrors.location` (string|string[]): Possible values are: "inline", "page" or [ "inline", "page" ].
- `pErrors.pageItem` (string): Item reference where an 'inline' error should display. Required when location = "inline".
- `pErrors.message` (string): The error message.
- `pErrors.unsafe` (boolean), optional: Pass true so that the message will be escaped by showErrors. Pass false if the message is already escaped and does not need to be escaped by showErrors.

### `apex.message.showPageSuccess(pMessage: String)`

Displays a page-level success message.

**Parameters**

- `pMessage` (String): Message text.

**Example**

```js
// Displays a page-level success message 'Changes saved!'.
apex.message.showPageSuccess( "Changes saved!" );
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.1 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aexjs/).
