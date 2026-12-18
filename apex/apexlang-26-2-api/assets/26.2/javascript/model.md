# `apex.model`

Source module: `images/libraries/apex/model.js`. Generated from documented JSDoc entries at `origin/release-26.2` (c343ad76cd).

The apex.model namespace contains methods used to manage client side Oracle APEX data models.

## Public namespaced APIs

### `apex.model.addChangesToSaveRequest(pRequestData: object, pModelId?: model.ModelId, pIncludeRelated?: boolean)`

Low level function to add changes for any of the specified models to a request.

**Parameters**

- `pRequestData` (object): An initial request object that will have all changes for the specified models added to it.
- `pModelId` (model.ModelId), optional: Model identifier as given in call to apex.model.create or just a model name. See apex.model.list for how this parameter is used to select which models to operate on.
- `pIncludeRelated` (boolean), optional: If true then any dependents of any selected models are included if they have changes.

**Returns** `function`: A function that must be called with the promise returned from the save request.

### `apex.model.anyChanges(pIncludeLocal?: boolean, pModelId?: model.ModelId, pIncludeRelated?: boolean)`

Returns true if any of the specified models have changes.

**Parameters**

- `pIncludeLocal` (boolean), optional: If true models that don't have a regionId will be included in the check for changes.
- `pModelId` (model.ModelId), optional: Model identifier as given in call to apex.model.create or just a model name. See apex.model.list for how this parameter is used to select which models to operate on.
- `pIncludeRelated` (boolean), optional: If true then any dependents of any selected models are included in check

**Returns** `boolean`: true if any of the specified models have changed.

**Example**

```js
if ( apex.model.anyChanges() ) {
    apex.message.alert("Save Changes");
}
```

### `apex.model.anyErrors(pIncludeLocal?: boolean, pModelId?: model.ModelId, pIncludeRelated?: boolean)`

Returns true if any of the specified models have errors.

**Parameters**

- `pIncludeLocal` (boolean), optional: If true models that don't have a regionId will be included in check for errors.
- `pModelId` (model.ModelId), optional: Model identifier as given in call to apex.model.create or just a model name. See apex.model.list for how this parameter is used to select which models to operate on.
- `pIncludeRelated` (boolean), optional: If true then any dependents of any selected models are included in check.

**Returns** `boolean`: true if any of the specified models have errors.

**Example**

```js
if ( apex.model.anyErrors() ) {
    apex.message.alert("Fix Errors");
}
```

### `apex.model.create(pModelId: model.ModelId, pOptions: object, pData?: (array|object), pTotal?: number, pMoreData?: boolean, pDataOverflow?: boolean)`

Create a model with the given identity, options and optionally initial data.

**Parameters**

- `pModelId` (model.ModelId): Model identifier. Must be unique for the page. Creating a model with an identifier that already exists will overwrite the existing model.
- `pOptions` (object): Model options. All properties are optional unless specified otherwise.
- `pOptions.shape` (string): The shape of data the model holds. One of "table", "tree", or "record". The default is "table".
- `pOptions.recordIsArray` (boolean): If true record fields are stored in an array otherwise the record is an object. If recordIsArray is true then the field metadata must include the index property. The default is false.
- `pOptions.hasTotalRecords` (boolean): Only applies if shape is "table". If true the sever will always provide the total number of records. The default is false unless paginationType is "none".
- `pOptions.genIdPrefix` (string): A string prefix to use when generating ids for inserted records. The default is "t".
- `pOptions.fields` (Object.): This required option defines the fields of each record. Each property is the name of a field. The value is a model.FieldMeta object with metadata about the field that the model uses.
- `pOptions.regionId` (string): Primary region ID that this model is associated with for the purpose of exchanging data with the APEX server. If there is no regionId then the model cannot use standard requests to fetch or save data and therefore is just a local model. The default is null.
- `pOptions.ajaxIdentifier` (string): The Ajax Identifier used to identify the Ajax call to fetch or save data. The default is null.
- `pOptions.pageItemsToSubmit` (string[]): An array of page item names to submit when fetching and saving data. The default is null.
- `pOptions.regionData` (object): Additional data to send at the region level for all requests. The default is an empty object.
- `pOptions.fetchData` (object): Additional data to send in fetch requests. The default is an empty object.
- `pOptions.saveData` (object): Additional data to send in save requests. The default is an empty object.
- `pOptions.requestOptions` (object): The properties of this object are included in the options object of apex.server.plugin for any ajax requests made by the model. Setting the loadingIndicator property will be ignored. See the makeLoadingIndicator property for how to control the loading indicator.
- `pOptions.version` ((number|string)): This is the version (could be a hash) of the model definition. The value is opaque to the model. It is sent in all requests; fetch, save etc. If the server detects that the version is different than it expects then it returns an error. This is to ensure that the client and server agree on the general model and field definitions. The default is 1. This…
- `pOptions.parentModel` (model.ModelId): Model identifier of parent (master) model or null if there is no parent. The default is null.
- `pOptions.parentRecordId` (string): Only applies if parentModel is given. The record id of the record in the parent model that this model is associated with. Typically, this model's ModelId instance and the parentRecordId are the same. The default is null.
- `pOptions.editable` (boolean): If true the model is editable and false otherwise. The default is false.
- `pOptions.trackChanges` (boolean): If true changes to the model are tracked and can be saved. If false changes are not tracked and cannot be saved. Setting to false is useful for making optimistic UI updates. This is when changes are persisted in some other way and the model is updated to reflect the changes that were already saved. This only applies if editable is true. The default is true.
- `pOptions.onlyMarkForDelete` (boolean): If false deleted records are removed from the collection. If true then deleted records are marked as deleted but remain in the collection. The default is true however if trackChanges is false then onlyMarkForDelete is also false.
- `pOptions.identityField` ((string|string[])): Name of identity field or an array of identity field names if the records have a multivalued primary key. Required if editable is true and shape is not "record". It is a best practice to specify the identityField even if the model is not editable as it can be useful for pagination, selection, and fetching additional data. The default is null.
- `pOptions.childrenField` (string): This only applies for tree shape models. The name of the field that contains an array of node children. The default is null.
- `pOptions.parentIdentityField` (string): This only applies for tree shape models. The name of parent node identity field. The default is null.
- `pOptions.metaField` (string): The name of meta field. The meta field stores metadata about the record and possibly record fields The default is null.
- `pOptions.check` (model.CheckCallback): A function that is called to do additional permission checking.
- `pOptions.delayClearData` (boolean): If false, data is cleared right way. If true, data is cleared after the next fetch completes. The default is false. Currently only applies to table shape models. See model#clearData.
- `pOptions.paginationType` (string): One of "none", "one", "progressive". none: No paging. The server has given all the data it has (it may be capped, but you can't get more) one: The model contains just one page at a time. When it asks the server for a new page it replaces the previous one. progressive: The model will keep adding to its collection as it gets additional pages from the server…
- `pOptions.pageSize` (number): This is the number of table rows (records) to fetch from the server. This only applies to table shape models. The default is 100.
- `pOptions.makeLoadingIndicator` (function): function(jQuery[] progressViews, Object[] progressOptions) . This is a function that receives an array of progress views and a corresponding array of progress options and returns a function suitable for the apex.server.plugin loadingIndicator option. It can also return null to disable showing any loading indicator. If not specified the default is to show…
- `pOptions.callServer` (function): - function(object requestData, object requestOptions) -> promise . A function that is called in place of apex.server.plugin for all Ajax requests the model makes. This has the same signature as apex.server.plugin with the optional pAjaxIdentifier parameter omitted. The jQuery promise returned must be resolved with the response data. This option allows…
- `pOptions.visibilityFilter` (function): function(model model, record record, object visibilityFilterContext) -> boolean A function called by model.updateVisibility to determine which records are visible. This is also called when adding new records to the model. The function takes this model, the record, and the visibilityFilterContext as arguments and returns true if the record is visible and…
- `pOptions.visibilityFilterContext` (object): An object value to pass to the visibilityFilter .
- `pData` ((array|object)), optional: Initial data to add to the model. For table shape data it is an array of model.Record. For tree shape models it is a model.Node for the root. For record shape data it is a single model.Record. If null or not given there is no initial data.
- `pTotal` (number), optional: Total number of records in the server's collection. Only applies for table shape models.
- `pMoreData` (boolean), optional: If true there is more data available on the server for this model. If false pData contains all the data. If omitted or null determine if there is more data based on pData and pTotal . If pTotal is not given assume there is more data on server. Only applies for table shape models and only if paginationType is not "none". For record shape models can be false…
- `pDataOverflow` (boolean), optional: If true there is more than the sever configured maximum allowed records for this model. In other words the database has more records in the result set than it is willing to return. Putting a limit on the amount of data that can be returned is typically done so that both client and server resources are not overwhelmed. Only applies for table shape models.

**Returns** `model`

### `apex.model.destroy(pModelId: model.ModelId)`

Destroy and remove a model by its identifier.

**Parameters**

- `pModelId` (model.ModelId): Model identifier as given in call to apex.model.create or just a model name.

**Example**

```js
apex.model.destroy("MyModel");
```

### `apex.model.get(pModelId: model.ModelId)`

Get a model by its model identifier.

**Parameters**

- `pModelId` (model.ModelId): Model identifier as given in call to apex.model.create.

**Returns** `model`: The model identified by pModelId.

**Example**

```js
var myModel = apex.model.get("MyModel");
// ... do something with myModel
apex.model.release("MyModel");  // release it when done
```

### `apex.model.getMaxCachedModels()`

Get the max number of cached detail instance models.

**Returns** `number`: Max cached detail instance models.

### `apex.model.list(pIncludeLocal?: boolean, pModelId?: model.ModelId, pIncludeRelated?: boolean)`

Returns an array of all the currently defined model identifiers in no particular order.

**Parameters**

- `pIncludeLocal` (boolean), optional: If true models that don't have a regionId will be included.
- `pModelId` (model.ModelId), optional: Model identifier as given in call to apex.model.create or just a model name.
- `pIncludeRelated` (boolean), optional: If true then any dependents of any listed models are included.

**Returns** `model.ModelId[]`: Array of model identifiers

### `apex.model.multipleFetch(pRequestData?: object, pOptions?: object, pModelIds: array, pCallServer?: function)`

Fetches data for multiple models in a single Ajax request.

**Parameters**

- `pRequestData` (object), optional: An initial request object that will have fetch requests for the specified models added to it.
- `pOptions` (object), optional: Options to pass on to apex.server.plugin API.
- `pModelIds` (array): An array of model ids to fetch data for.
- `pCallServer` (function), optional: An optional function to call in place of apex.server.plugin. See the callServer option of apex.model.create for more information.

**Returns** `null|promise`: Returns the promise from apex.server.plugin, if there is at least one model to fetch data for. The promise is resolved with the ajax response data. Returns null if there are no valid model ids given or if all models are already busy fetching data.

### `apex.model.release(pModelId: model.ModelId)`

Release a model if it is not being used but may be used again in the future.

**Parameters**

- `pModelId` (model.ModelId): Model identifier as given in call to apex.model.create.

**Example**

```js
var myModel = apex.model.get("MyModel");
// ... do something with myModel
apex.model.release("MyModel");  // release it when done
```

### `apex.model.save(pRequestData?: object, pOptions?: object, pModelId?: model.ModelId, pIncludeRelated?: boolean, pCallServer?: function)`

Save any of the specified models that have changes.

**Parameters**

- `pRequestData` (object), optional: An initial request object that will have all changes for the specified models added to it.
- `pOptions` (object), optional: Options to pass on to apex.server.plugin API.
- `pModelId` (model.ModelId), optional: Model identifier as given in call to apex.model.create or just a model name.
- `pIncludeRelated` (boolean), optional: If true then any dependents of any selected models are included in check.
- `pCallServer` (function), optional: An optional function to call in place of apex.server.plugin. See the callServer option of apex.model.create for more information.

**Returns** `null|promise`: The promise from apex.server.plugin if a save request is sent or null if there are no changed models to save.

**Example**

```js
apex.model.save();
```

### `apex.model.setMaxCachedModels(n: number)`

Set the max number of cached unreferenced, unchanged detail instance models that will be kept.

**Parameters**

- `n` (number): Number of unreferenced, unchanged detail instance models that will be kept.


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.2 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.2/aexjs/).
