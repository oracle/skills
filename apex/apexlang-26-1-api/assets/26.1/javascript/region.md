# `apex.region`

Source module: `images/libraries/apex/region.js`. Generated from documented JSDoc entries at `origin/release-26.1` (c7510cf46e).

The apex.region namespace contains global functions related to Oracle APEX regions.

## Public namespaced APIs

### `apex.region(pRegionId: string)`

Return a region interface for the given region id.

**Parameters**

- `pRegionId` (string): Region id or region DOM id. It is a best practice to give a region an HTML DOM id if it is going to be used from JavaScript otherwise an internally generated id is used. The region DOM id is substituted in the region template using the #DOM_ID# string. The region id can be found by viewing the page source in the browser.

**Returns** `region | null`: The region interface or null if there is no element with the given pRegionId .

### `apex.region.create(pRegionId: string, pRegionImpl: object|function)`

This function is only used by region plug-in developers.

**Parameters**

- `pRegionId` (string): Region id or region HTML DOM id. This comes from the PL/SQL plug-in parameter p_region.dom_id .
- `pRegionImpl` (object|function): An object that provides the methods and properties for the region interface. All the properties of this object are copied to the region interface. It should provide a string type property. It can provide any additional methods that would be useful to developers. A default implementation is provided for any standard methods or properties omitted. See region…

### `apex.region.destroy(pRegionId: string)`

This function is only for region plug-in developers.

**Parameters**

- `pRegionId` (string): Region id or region DOM id. It is a best practice to give a region an HTML DOM id if it is going to be used from JavaScript otherwise an internally generated id is used. The region DOM id is substituted in the region template using the #DOM_ID# string. The region id can be found by viewing the page source in the browser.

**Example**

```js
apex.region.destroy( someRegionId );
```

### `apex.region.findClosest(pTarget: Element | string)`

Returns the region that contains the pTarget element.

**Parameters**

- `pTarget` (Element | string): A DOM element or CSS selector suitable as the first argument to the jQuery function.

**Returns** `region | null`: A region interface or null if the element corresponding to pTarget is not inside a region.

**Example**

```js
apex.jQuery( ".refresh-button" ).on( "click", function( event ) {
    var region = apex.region.findClosest( event.target );
    if ( region ) {
        region.refresh();
    }
});
```

### `apex.region.isRegion(pRegionId: string)`

This function returns true if and only if there is a DOM element with id equal to pRegionId that has had a region interface created for it with apex.region.create.

**Parameters**

- `pRegionId` (string): Region id or region DOM id. It is a best practice to give a region a HTML DOM id if it is going to be used from JavaScript otherwise an internally generated id is used. The region DOM id is substituted in the region template using the #DOM_ID# string. The region id can be found by viewing the page source in the browser.

**Returns** `boolean`: true if there is an element with the given id that supports the region interface.

**Example**

```js
if ( apex.region.isRegion( someId ) ) {
    apex.region( someId ).focus();
}
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.1 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aexjs/).
