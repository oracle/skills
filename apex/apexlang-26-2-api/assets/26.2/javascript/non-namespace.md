# APEX 26.2 non-namespace JavaScript APIs

Public interface and class members documented outside an `apex.*` namespace. Load this page only when the API is reached through a returned interface or instance.

### `cardsRegion.prototype.firstPage()`

Display the first page of items.

**Returns** `boolean`: true for success, false if a page is currently being rendered.

**Example**

```js
apex.region( "regionDomId" ).firstPage();
```

### `cardsRegion.prototype.focus()`

Set focus to the cards region if possible.

**Example**

```js
apex.region( "regionDomId" ).focus();
```

### `cardsRegion.prototype.getCurrentItem()`

Returns the current item as a jQuery object.

**Returns** `jQuery`: The current item or null if not supported.

**Example**

```js
var currentItem$ = apex.region( "regionDomId" ).getCurrentItem();
console.log( "make use of current item", currentItem$ );
```

### `cardsRegion.prototype.getCurrentItemValue()`

Returns the value of the current item.

**Returns** `string`: The current item value or null if not supported.

### `cardsRegion.prototype.getModel()`

Return the model currently being used by this view.

**Returns** `model`: The current model.

### `cardsRegion.prototype.getPageInfo()`

Return information about the current pagination state of the view.

**Returns** `?tableModelViewBase.pageInfo`

**Example**

```js
var info = apex.region( "regionDomId" ).getPageInfo();
console.log("current and total pages", info.currentPage, info.totalPages );
```

### `cardsRegion.prototype.getRecords(pElements$: jQuery)`

Given a jQuery object with one or more item elements return the corresponding model records.

**Parameters**

- `pElements$` (jQuery): A jQuery object of item elements such as returned by cardsRegion#getSelection.

**Returns** `model.Record[]`: Array of records from the model corresponding to the item elements.

### `cardsRegion.prototype.getSelectedRecords()`

Return the underlying data model records corresponding to the current selection.

**Returns** `?model.Record[]`: Array of records from the model corresponding to the selected items. Returns null if selection is not supported.

### `cardsRegion.prototype.getSelectedValues()`

Returns the value for each record returned by cardsRegion#getSelectedRecords.

**Returns** `?string[]`: Array of selected record values. Returns null if selection is not supported.

### `cardsRegion.prototype.getSelection()`

Return the currently selected items as a jQuery collection.

**Returns** `?jQuery`: The selected item elements as a jQuery collection. Returns null if selection isn't supported or the report is not initialized.

### `cardsRegion.prototype.gotoPage(pPageNumber: number)`

Go to the specified page number.

**Parameters**

- `pPageNumber` (number): zero based page number

**Returns** `boolean`: true for success, false if a page is currently being rendered.

**Example**

```js
apex.region( "regionDomId" ).gotoPage( 3 );
```

### `cardsRegion.prototype.lastPage()`

Display the last page of items.

**Returns** `boolean`: true for success, false if a page is currently being rendered.

**Example**

```js
apex.region( "regionDomId" ).lastPage();
```

### `cardsRegion.prototype.loadMore()`

Load more records into the view.

**Returns** `boolean`: true for success, false if a page is currently being rendered.

### `cardsRegion.prototype.nextPage()`

Display the next page of items.

**Returns** `boolean`: true for success, false if a page is currently being rendered.

**Example**

```js
apex.region( "regionDomId" ).nextPage();
```

### `cardsRegion.prototype.previousPage()`

Display the previous page of items.

**Returns** `boolean`: true for success, false if a page is currently being rendered.

**Example**

```js
apex.region( "regionDomId" ).previousPage();
```

### `cardsRegion.prototype.refresh()`

Refreshes the report with new data from the server.

**Returns** `Promise`: A promise that is resolved with no arguments when the refresh is complete.

### `cardsRegion.prototype.refreshView()`

Refreshes the view (re-renders the DOM) without fetching new data from the server.

### `cardsRegion.prototype.selectAll(pFocus?: ?boolean, pNoNotify?: boolean)`

Select all the items in the report that can be selected.

**Parameters**

- `pFocus` (?boolean), optional: If true the first selected item is given focus. If false the first selected item is made focusable. If null or not given the current item and focus is not changed.
- `pNoNotify` (boolean), optional: If true the selection change notification will be suppressed.

**Example**

```js
apex.region( "regionDomId" ).selectAll();
```

### `cardsRegion.prototype.setCurrentItem(pItem$: jQuery, pFocus?: boolean)`

Sets the last focused item to the given pItem$.

**Parameters**

- `pItem$` (jQuery): The item to make current.
- `pFocus` (boolean), optional: If true also focus the item.

**Example**

```js
var currentItem$ = $( "#regionDomId .my-item" ).first();
apex.region( "regionDomId" ).setCurrentItem( currentItem$, true );
```

### `cardsRegion.prototype.setCurrentItemValue(pItemValue: string, pFocus?: boolean)`

Sets the last focused item to the one with the given pItemValue.

**Parameters**

- `pItemValue` (string): The value of an item.
- `pFocus` (boolean), optional: If true also focus the item.

### `cardsRegion.prototype.setSelectedRecords(pRecords: model.Record[], pFocus?: boolean, pNoNotify?: boolean)`

Selects the report items that correspond to the given data model records.

**Parameters**

- `pRecords` (model.Record[]): Array of data model records to select.
- `pFocus` (boolean), optional: If true the first record of the selection is given focus.
- `pNoNotify` (boolean), optional: If true the selection change event will be suppressed.

**Returns** `number`: Count of the items actually selected or -1 if called before the report is initialized or there is no data or selection is not supported.

### `cardsRegion.prototype.setSelectedValues(pValues: string[], pFocus?: boolean, pNoNotify?: boolean)`

Selects the report items that correspond to the given values.

**Parameters**

- `pValues` (string[]): Values to process.
- `pFocus` (boolean), optional: If true the first record of the selection is given focus.
- `pNoNotify` (boolean), optional: If true the selection change event will be suppressed.

**Returns** `number`: Count of the items actually selected or -1 if called before the report is initialized or selection is not supported.

### `cardsRegion.prototype.setSelection(pElements$: jQuery, pFocus?: boolean, pNoNotify?: boolean)`

Set the selected items.

**Parameters**

- `pElements$` (jQuery): A jQuery object with item elements such as the return value of {@Link cardsRegion#getSelection}.
- `pFocus` (boolean), optional: If true the first item element of the selection is given focus.
- `pNoNotify` (boolean), optional: If true the selection change event will be suppressed.

**Example**

```js
var item$ = $( "#regionDomId .my-item" ).first();
apex.region( "regionDomId" ).setSelection( item$, true );
```

### `chartRegion.prototype.off(args: ...*)`

Removes an event handler from the JET component element associated with this region.

**Parameters**

- `args` (...*): Other arguments to be passed to the widget's jQuery object off method such as selector, data, and handler.

**Example**

```js
apex.region( "myStockChart" ).off( "ojviewportchange" );
```

### `chartRegion.prototype.on(args: ...*)`

Attaches an event handler to the JET component element associated with this region.

**Parameters**

- `args` (...*): Other arguments to be passed to the widget's jQuery object on method such as selector, data, and handler.

**Example**

```js
apex.region( "myStockChart" ).on( "ojviewportchange", function( event, data ) {
    console.log( "viewport changed", data.xMax, data.xMin );
    // do something in response to viewport change event
} );
```

### `interactiveGrid.copyDefaultToolbar()`

Returns a copy of the default Interactive Grid toolbar data structure.

**Returns** `interactiveGrid.toolbarData`: Returns an array containing a copy of the default Interactive Grid toolbar metadata.

### `interactiveReportRegion.prototype.focus()`

Set focus to the Interactive Report if possible.

**Example**

```js
apex.region( "regionDomId" ).focus();
```

### `interactiveReportRegion.prototype.getCurrentRow()`

Returns the current row as a jQuery object.

**Returns** `jQuery`: The current row or null if not supported.

**Example**

```js
var current$ = apex.region( "regionDomId" ).getCurrentRow();
console.log( "make use of current row", current$ );
```

### `interactiveReportRegion.prototype.getCurrentRowValue()`

Returns the value of the current row.

**Returns** `string`: The current row value or null if not supported.

### `interactiveReportRegion.prototype.getSelectedValues()`

Returns the value for each selected row.

**Returns** `?string[]`: Array of selected record values. Returns null if selection is not supported.

### `interactiveReportRegion.prototype.getSelection()`

Return the currently selected rows as a jQuery collection.

**Returns** `?jQuery`: The selected row elements as a jQuery collection. Returns null if selection isn't supported.

**Example**

```js
var selection$ = apex.region( "regionDomId" ).getSelection();
console.log( "make use of selected rows", selection$ );
```

### `interactiveReportRegion.prototype.getViewName()`

Get the name of the current view.

**Returns** `string`: The current view mode.

**Example**

```js
var view = apex.region( "regionDomId" ).getViewName();
```

### `interactiveReportRegion.prototype.refresh(pKeepPagination?: boolean)`

Refreshes the report with new data from the server.

**Parameters**

- `pKeepPagination` (boolean), optional: Controls the pagination and scroll behavior after refresh.

**Example**

```js
apex.region( "regionDomId" ).refresh( true );
```

### `interactiveReportRegion.prototype.selectAll(pFocus?: ?boolean, pNoNotify?: boolean)`

Select all the rows in the report that can be selected.

**Parameters**

- `pFocus` (?boolean), optional: If true the first selected row is given focus. If false the first selected row is made focusable. If null or not given the current item and focus is not changed.
- `pNoNotify` (boolean), optional: If true the selection change notification will be suppressed.

**Example**

```js
apex.region( "regionDomId" ).selectAll();
```

### `interactiveReportRegion.prototype.setCurrentRow(pRow$: jQuery, pFocus?: boolean)`

Sets the last focused row to the given pRow$.

**Parameters**

- `pRow$` (jQuery): The row to make current.
- `pFocus` (boolean), optional: If true also focus the row.

**Example**

```js
var current$ = $( "#regionDomId .my-row" ).first().closest( "tr" );
apex.region( "regionDomId" ).setCurrentRow( current$, true );
```

### `interactiveReportRegion.prototype.setCurrentRowValue(pRowValue: string, pFocus?: boolean)`

Sets the last focused row to the one with the given pRowValue.

**Parameters**

- `pRowValue` (string): The value of a row.
- `pFocus` (boolean), optional: If true also focus the row.

### `interactiveReportRegion.prototype.setSelectedValues(pValues: string[], pFocus?: boolean, pNoNotify?: boolean)`

Selects the report rows that correspond to the given values.

**Parameters**

- `pValues` (string[]): Values to process.
- `pFocus` (boolean), optional: If true the first row of the selection is given focus.
- `pNoNotify` (boolean), optional: If true the selection change event will be suppressed.

**Returns** `number`: Count of the rows actually selected or -1 if selection is not supported.

### `interactiveReportRegion.prototype.setSelection(pElements$: jQuery, pFocus?: boolean, pNoNotify?: boolean)`

Set the selected rows.

**Parameters**

- `pElements$` (jQuery): A jQuery object with row elements such as the return value of getSelection.
- `pFocus` (boolean), optional: If true the first row element of the selection is given focus.
- `pNoNotify` (boolean), optional: If true the selection change event will be suppressed.

**Example**

```js
var toSelect$ = $( "#regionDomId .my-row" ).first().closest( "tr" );
apex.region( "regionDomId" ).setSelection( toSelect$, true );
```

### `item.prototype.whenReady()`

Returns a promise that is resolved when the item is fully ready to use.

**Returns** `Promise`

**Example**

```js
var theItem = apex.item( "P1_ITEM" );
theItem.whenReady().then( function() {
    theItem.setValue( "Some Value" );
} );
```

### `model.getRecord(pRecordId?: string|string[])`

Return the record for a given record id.

**Parameters**

- `pRecordId` (string|string[]), optional: The record id.

**Returns** `model.Record|null`: Record or null if no record corresponding to pRecordId is found.

**Example**

```js
record = model.getRecord( "001002" );
```

### `region.alternateLoadingIndicator(pElement: Element, pLoadingIndicator$: jQuery)`

Return an alternative loading indicator for the given element.

**Parameters**

- `pElement` (Element): DOM element that may represent a column item.
- `pLoadingIndicator$` (jQuery): A loading indicator that can be inserted in to the DOM where desired and returned or ignored.

**Returns** `jQuery`: loadingIndicator jQuery object or null if the region has no alternative for given element.

### `templateReportRegion.prototype.firstPage()`

Display the first page of rows.

**Returns** `boolean`: true for success, false if a page is currently being rendered.

**Example**

```js
apex.region( "regionDomId" ).firstPage();
```

### `templateReportRegion.prototype.focus()`

Set focus to the templateReport if possible.

**Example**

```js
apex.region( "regionDomId" ).focus();
```

### `templateReportRegion.prototype.getCurrentRow()`

Returns the current row as a jQuery object.

**Returns** `jQuery`: The current row or null if not supported.

**Example**

```js
var current$ = apex.region( "regionDomId" ).getCurrentRow();
console.log( "make use of current row", current$ );
```

### `templateReportRegion.prototype.getCurrentRowValue()`

Returns the value of the current row.

**Returns** `string`: The current row value or null if not supported.

### `templateReportRegion.prototype.getSelectedValues()`

Returns the value for each selected row.

**Returns** `?string[]`: Array of selected record values. Returns null if selection is not supported.

### `templateReportRegion.prototype.getSelection()`

Return the currently selected rows as a jQuery collection.

**Returns** `?jQuery`: The selected row elements as a jQuery collection. Returns null if selection isn't supported or the report is not initialized.

**Example**

```js
var selection$ = apex.region( "regionDomId" ).getSelection();
console.log( "make use of selected rows", selection$ );
```

### `templateReportRegion.prototype.lastPage()`

Display the last page of rows.

**Returns** `boolean`: true for success, false if a page is currently being rendered.

**Example**

```js
apex.region( "regionDomId" ).lastPage();
```

### `templateReportRegion.prototype.nextPage()`

Display the next page of rows.

**Returns** `boolean`: true for success, false if a page is currently being rendered.

**Example**

```js
apex.region( "regionDomId" ).nextPage();
```

### `templateReportRegion.prototype.previousPage()`

Display the previous page of rows.

**Returns** `boolean`: true for success, false if a page is currently being rendered.

**Example**

```js
apex.region( "regionDomId" ).previousPage();
```

### `templateReportRegion.prototype.refresh()`

Refreshes the report with new data from the server.

**Returns** `Promise`: A promise that is resolved with no arguments when the refresh is complete.

### `templateReportRegion.prototype.selectAll(pFocus?: ?boolean, pNoNotify?: boolean)`

Select all the rows in the report that can be selected.

**Parameters**

- `pFocus` (?boolean), optional: If true the first selected row is given focus. If false the first selected row is made focusable. If null or not given the current row and focus is not changed.
- `pNoNotify` (boolean), optional: If true the selection change notification will be suppressed.

**Example**

```js
apex.region( "regionDomId" ).selectAll();
```

### `templateReportRegion.prototype.setCurrentRow(pRow$: jQuery, pFocus?: boolean)`

Sets the last focused row to the given pRow$.

**Parameters**

- `pRow$` (jQuery): The row to make current.
- `pFocus` (boolean), optional: If true also focus the row.

**Example**

```js
var current$ = $( "#regionDomId .my-item" ).first();
apex.region( "regionDomId" ).setCurrentRow( current$, true );
```

### `templateReportRegion.prototype.setCurrentRowValue(pRowValue: string, pFocus?: boolean)`

Sets the last focused row to the one with the given pRowValue.

**Parameters**

- `pRowValue` (string): The value of a row.
- `pFocus` (boolean), optional: If true also focus the row.

### `templateReportRegion.prototype.setSelectedValues(pValues: string[], pFocus?: boolean, pNoNotify?: boolean)`

Selects the report rows that correspond to the given values.

**Parameters**

- `pValues` (string[]): Values to process.
- `pFocus` (boolean), optional: If true the first row of the selection is given focus.
- `pNoNotify` (boolean), optional: If true the selection change event will be suppressed.

**Returns** `number`: Count of the rows actually selected or -1 if called before the report is initialized or selection is not supported.

### `templateReportRegion.prototype.setSelection(pElements$: jQuery, pFocus?: boolean, pNoNotify?: boolean)`

Set the selected rows.

**Parameters**

- `pElements$` (jQuery): A jQuery object with row elements such as the return value of getSelection.
- `pFocus` (boolean), optional: If true the first row element of the selection is given focus.
- `pNoNotify` (boolean), optional: If true the selection change event will be suppressed.

**Example**

```js
var toSelect$ = $( "#regionDomId .my-item" ).first();
apex.region( "regionDomId" ).setSelection( toSelect$, true );
```

### `treeNodeAdapter.fetchChildNodes(pNode: treeNodeAdapter.node, pCallback: function)`

Fetch child nodes for the given node from a server (or by any other asynchronous means).

**Parameters**

- `pNode` (treeNodeAdapter.node): The node for which to fetch children.
- `pCallback` (function): Callback function; see the API contract for when it runs and its arguments.

### `treeNodeAdapter.isHidden(pNode: treeNodeAdapter.node)`

Returns the hidden state of a node.

**Parameters**

- `pNode` (treeNodeAdapter.node): The node from which to get the hidden state.

**Returns** `boolean`: true if the node is hidden and false otherwise.

### `treeNodeAdapter.renderNodeContent(pNode: treeNodeAdapter.node, pOut: apex.util.htmlBuilder, pOptions: Object, pState: Object) — deprecated`

This is an optional function used to render the node content.

**Parameters**

- `pNode` (treeNodeAdapter.node): The node from which to get the disabled state.
- `pOut` (apex.util.htmlBuilder): Call methods on this interface to render the node content.
- `pOptions` (Object): View options.
- `pOptions.iconType` (string): CSS class used in creating an icon. The treeView#iconType option value.
- `pOptions.labelClass` (string): CSS classes to use for the content label. The treeView#labelClass option.
- `pOptions.useLinks` (boolean): Used to determine how to render nodes that have a link. The treeView#useLinks option value.
- `pState` (Object): Node state information.
- `pState.selected` (boolean): If true the node is selected.
- `pState.level` (integer): This is the level of the node. Used for the aria-level attribute.
- `pState.disabled` (boolean): This is true if the node is disabled.
- `pState.hasChildren` (boolean): This is true if the node has children.
- `pState.expanded` (boolean): This is true if the node is expanded.
- `pState.accDescriptionId` (string): A unique id that can be used for rendering an accessible node description if there is one. For example by associating a visually hidden element containing the description with the node using attribute aria-describedby .

### `treeView.makeDefaultNodeAdapter(pData: treeNodeAdapter.defaultNode, pTypes?: treeNodeTypes, pHasIdentity?: boolean, pInitialExpandedNodeIds?: Array)`

Returns a default node adapter.

**Parameters**

- `pData` (treeNodeAdapter.defaultNode): This object is the root node of the tree.
- `pTypes` (treeNodeTypes), optional: A treeNodeAdapter.typeInfo structure with metadata about the node types.
- `pHasIdentity` (boolean), optional: Set to true if the tree model nodes have identity ( id property). Set to false if nodes do not have identity. The default is true. This argument can be omitted if the pInitialExpandedNodeIds argument is given.
- `pInitialExpandedNodeIds` (Array), optional: An array of node ids for all the nodes that should be initially expanded.

**Returns** `treeNodeAdapter`: The default node adapter for the given data.

For the complete release contract, see the [APEX 26.2 JavaScript API](https://docs.oracle.com/en/database/oracle/apex/26.2/aexjs/).
