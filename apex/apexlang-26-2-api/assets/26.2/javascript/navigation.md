# `apex.navigation`

Source module: `images/libraries/apex/navigation.js`. Generated from documented JSDoc entries at `origin/release-26.2` (c343ad76cd).

This namespace contains functions related to dialog, popup, and redirect functionality of Oracle APEX.

## Public namespaced APIs

### `apex.navigation.dialog(pUrl: string, pOptions: Object, pCssClasses: string, pTriggeringElement: string)`

Opens the specified page ( pUrl ) in a dialog.

**Parameters**

- `pUrl` (string): The URL of the page to load as a dialog. The URL can be the return value of APEX_PAGE.GET_PAGE even for dialog pages.
- `pOptions` (Object): Identifies the attributes of the dialog, such as height, width, maxWidth, title, modal.
- `pOptions.title` (string), optional: The title of the dialog. The default is the name of the page. This option only applies to a modal dialog.
- `pOptions.height` (number), optional: The height of dialog content area, in pixels. The default is 500. This option only applies to a non-modal dialog.
- `pOptions.width` (number), optional: The width of window content area, in pixels. The default is 500. This option only applies to a non-modal dialog.
- `pOptions.maxWidth` (number), optional: The maximum width of window content area, in pixels. The default is 1500.
- `pOptions.modal` (boolean), optional: If true (the default), the url will be opened in a modal dialog. If false, the url will be opened in a non-modal popup.
- `pOptions.*` (*), optional: Additional options supported by the underlying dialog implementation. For example, to define jQuery UI Dialog attribute resizable , set to resizable:true See Also : See jQuery UI documentation of Dialog widget for all other available options for a modal dialog. http://api.jqueryui.com/dialog/
- `pCssClasses` (string): Identifies the CSS classes, if any, to be applied to the dialog, and appended on to the dialogClass attribute. Look in the corresponding page template to determine what classes to use.
- `pTriggeringElement` (string): jQuery selector to identify the APEX page element opening the dialog. The apexafterclosedialog or apexafterclosecanceldialog event is triggered on this page element.

**Example**

```js
apex.navigation.dialog(
        apex.items.P1_DIALOG_URL.value,
        {
            title:'Orders',
            height:'480',
            width:'800',
            modal:true,
            resizable:true
        },
        't-Dialog-page--standard',
        '#mybutton' );
```

### `apex.navigation.dialog.cancel(pIsModal: boolean)`

Closes the dialog window.

**Parameters**

- `pIsModal` (boolean): If true, then the dialog is identified as being modal. If false, then the dialog is identified as being non-modal.

**Example**

```js
apex.navigation.dialog.cancel( true );
```

### `apex.navigation.dialog.close(pIsModal: boolean, pAction?: string|function | Object)`

Executes an action and then closes the dialog window.

**Parameters**

- `pIsModal` (boolean): If true, then the dialog is identified as being modal. If false, then the dialog is identified as being non-modal.
- `pAction` (string|function | Object), optional: The action can be one of the following: a URL which will trigger a redirect in the parent page a function to redirect to a different dialog page false to cancel the dialog an object of page items and values which will be exposed in the apexafterclosedialog or apexafterclosecanceldialog event an array of page item names, the values will be gathered from the…

**Example**

```js
apex.navigation.dialog.close( true, ["P3_EMPNO","P3_ENAME"] );
```

### `apex.navigation.dialog.registerCloseHandler(pOptions: Object) — deprecated`

Registers the internal "close" event of a dialog.

**Parameters**

- `pOptions` (Object): Has to contain the following attributes:
- `pOptions.handler$` (Object), optional: jQuery object where the event will be registered for.
- `pOptions.dialog` (Element|Object), optional: DOM Element/jQuery/... object of the current dialog instance which will be passed into the open dialog call if the existing dialog should be re-used.
- `pOptions.closeFunction` (function), optional: Function which is used to close the dialog.

### `apex.navigation.openInNewWindow(pURL: string, pWindowName?: string, pOptions?: Object)`

Opens the given URL in a new named window or tab (the browser / browser user preference settings may control if a window or tab is used).

**Parameters**

- `pURL` (string): The URL of the page to load.
- `pWindowName` (string), optional: The name of the window. The default is "_blank".
- `pOptions` (Object), optional: Options object with these properties:
- `pOptions.altSuffix` (string), optional: An Alternative suffix to append to pWindowName to make it unique.
- `pOptions.favorTabbedBrowsing` (boolean), optional: If true, don't try to force a new window for the benefit of being able to focus it.
- `pOptions.noopener` (boolean), optional: If true the new opened window does not have access to this window via its window.opener property. The default is true if the new window name is "_blank" and false otherwise.

**Returns** `Object|null`: The window object of named window or null if window was not opened. Note that if option noopener is true then the return value is always null.

**Example**

```js
var myWindow = apex.navigation.openInNewWindow( url, "MyWindow" );
```

### `apex.navigation.popup(pOptions: Object)`

Opens the given URL in a new typically named popup window.

**Parameters**

- `pOptions` (Object): An object with the following optional properties:
- `pOptions.url` (string), optional: The page URL to open in the window. The default is "about:blank".
- `pOptions.name` (string), optional: The name of the window. The default is "_blank", which opens a new unnamed window.
- `pOptions.height` (number), optional: The height of window content area in pixels. The default is 600.
- `pOptions.width` (number), optional: The width of window content area in pixels. The default is 600.
- `pOptions.scroll` (string), optional: "yes" or "no". The default is "no".
- `pOptions.resizeable` (string), optional: "yes" or "no". The default is "yes".
- `pOptions.toolbar` (string), optional: "yes" or "no". The default is "no".
- `pOptions.location` (string), optional: "yes" or "no". The default is "no".
- `pOptions.statusbar` (string), optional: "yes" or "no". The default is "no". This controls the status feature.
- `pOptions.menubar` (string), optional: "yes" or "no". The default is "no".

**Returns** `Object|null`: The window object of named window or null, if window was not opened.

**Example**

```js
var myPopupWindow = apex.navigation.popup (
    {
        url:    "about:blank",
        name:   "_blank",
        width:  400,
        height: 400
    }
    );
```

### `apex.navigation.popup.close(pItem: Element|string, pValue: string)`

Sets the value of the item in the parent window (pItem) with (pValue), and then closes the popup window.

**Parameters**

- `pItem` (Element|string): The DOM Element or string id (item name) of the page item to be set with the value of pValue .
- `pValue` (string): The value to be save to the page item referenced in pItem .

**Example**

```js
apex.navigation.popup.close ( "P3_STATUS", "Action Processed." );
```

### `apex.navigation.redirect(pWhere: string, pIgnoreUnsavedChanges?: boolean)`

Opens the specified page (pWhere) in the current window.

**Parameters**

- `pWhere` (string): The URL of the page to open.
- `pIgnoreUnsavedChanges` (boolean), optional: Whether to ignore the checks for unsaved changes. The default is false.

**Example**

```js
apex.navigation.redirect ( "f?p=&APP_ID.:3:&APP_SESSION.::NO:RP::" );
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.2 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.2/aexjs/).
