# `apex.util.delayLinger`

Source module: `images/libraries/apex/util.js`. Generated from documented JSDoc entries at `origin/release-26.1` (c7510cf46e).

The delayLinger namespace solves the problem of flashing progress indicators (such as spinners).

## Public namespaced APIs

### `apex.util.applyNamedTemplate(pTemplateName: string, pOptions?: Object)`

This function applies a template by name.

**Parameters**

- `pTemplateName` (string): The name of the template.
- `pOptions` (Object), optional: An options object with the all properties that specifies how the template is to be processed. See pOptions of apex.util.applyTemplate for the supported options. It has the following extra option:
- `pOptions.args` (Object), optional: An object map of argument values for the placeholders of the template. The arguments values are templates that are processed when the template is applied. The template can span multiple lines and include any directives including with apply . The default is an empty object.

**Returns** `string`: The template string with replacement tokens substituted with data values.

**Example**

```js
const output = apex.util.applyNamedTemplate( "THEME$AVATAR", {
    args: {
        "TYPE": "INITIALS",
        "INITIALS": "{if P1_INITIALS/}&P1_INITIALS.{else/}N/A{endif/}"
    }
} );
$( "#parent" ).append( output );
```

### `apex.util.applyTemplate(pTemplate: string, pOptions?: Object)`

This function applies data to a template.

**Parameters**

- `pTemplate` (string): A template string with any number of replacement tokens as described above.
- `pOptions` (Object), optional: An options object with the following properties that specifies how the template is to be processed:
- `pOptions.placeholders` (Object), optional: An object map of placeholder names to values. The default is an empty object.
- `pOptions.directives` (boolean), optional: Specify if directives are processed. If true directives are processed. If false directives are ignored and remain part of the text. The default is true.
- `pOptions.defaultEscapeFilter` (string|false), optional: One of the above escape-filter values or false. The default is HTML. This is the escaping/filtering that is done if the substitution token doesn't specify an escape-filter. If a model column definition has an escape property then it will override the default escaping. This can also be false to turn off escaping (even when the substitution token includes an…
- `pOptions.includePageItems` (boolean), optional: If true the current value of page items are substituted. The default is true.
- `pOptions.model` (model), optional: The model interface used to get column item values. The default is null.
- `pOptions.record` (model.Record), optional: The record in the model to get column item values from. Option model must also be provided. The default is null.
- `pOptions.extraSubstitutions` (Object), optional: An object map of extra substitutions. The default is an empty object.
- `pOptions.includeBuiltinSubstitutions` (boolean), optional: If true built-in substitutions such as APP_ID are done. The default is true.
- `pOptions.falseValues` (string[]), optional: An array of values that are considered false in if directive tests. Empty string and an item that doesn't exist are always considered false. The default is ["FALSE", "F", "f", "N", "n", "0"]
- `pOptions.iterationCallback` (function), optional: A function called during loop directive iteration before each item or record and just once before processing a template when options model and record are provided. The function signature is: callback(loopArg, model, record, index, placeholders, extraSubstitutions) . The index parameter is the 0 based index of the item or record in the collection being…
- `pOptions.id` (string), optional: HTML DOM id. Used as value for the APEX$DOM_ID placeholder. The default is a random id.
- `pOptions.idPostfix` (string), optional: Postfix which is added if applyTemplate has to generate an HTML DOM id in the output. Used as postfix for the APEX$DOM_ID placeholder. The default is empty string.
- `pOptions.isLazyLoading` (boolean), optional: Set to true if the template uses lazy loading to load its data and skeleton markup should be rendered instead. Used as value for the APEX$IS_LAZY_LOADING placeholder. The default is false.
- `pOptions.componentCSSClasses` (boolean), optional: CSS classes specified for the region. Used as value for the APEX$COMPONENT_CSS_CLASSES placeholder. The default is empty string.

**Returns** `string`: The template string with replacement tokens substituted with data values.

**Example**

```js
apex.jQuery( "#photo" ).html(
    apex.util.applyTemplate(
        "" ) );
```

### `apex.util.defineTemplates(pTemplates: object[])`

Define one or more named templates.

**Parameters**

- `pTemplates` (object[]): An array of template definitions Template definition properties:
- `pTemplates.name` (string): The template name. The name should be an uppercase alpha numeric plus "_", ".", and "$" string.
- `pTemplates.template` (string): The template string. See apex.util.applyTemplate for the syntax of a template string.
- `pTemplates.defaultEscape` (string), optional: The default escape filter for arguments that don't have an escape filter. Possible values are "ATTR", "HTML", "STRIPHTML", and "RAW". The default is null.
- `pTemplates.args` (object[]), optional: An array of arguments that are used as placeholders of the template.
- `pTemplates.args.name` (string): The name of the argument. The name can be used as a placeholder in the template string.
- `pTemplates.args.required` (boolean), optional: If true the formal argument must be given and have a non-empty value. Any argument that is not required is optional and if no formal argument is given its value is empty string or the value of default if defined.
- `pTemplates.args.default` (string), optional: A default value to use if one is not supplied in with apply directive.
- `pTemplates.args.escape` (string), optional: The actual argument value is escaped after any substitutions. Possible values are "ATTR", "HTML", "STRIPHTML", and "RAW".
- `pTemplates.cssFileUrls` (object[]), optional: Cascading Style Sheet file URLs to be loaded with this template. These files will be added as link elements in the DOM if needed when the template is applied for the first time using apex.util.applyTemplate.
- `pTemplates.cssFileUrls.url` (string): The URL of the file.
- `pTemplates.cssFileUrls.media` (string), optional: The media attribute of the link element.
- `pTemplates.cssFileUrls.attr` (object), optional: Additional attributes of the link element.
- `pTemplates.javaScriptFileUrls` (object[]), optional: JavaScript file URLs to be loaded with this template. These files will be added as script elements in the DOM if needed when the template is applied for the first time using apex.util.applyTemplate.
- `pTemplates.javaScriptFileUrls.url` (string): The URL of the file.
- `pTemplates.javaScriptFileUrls.requireJsModule` (string), optional: The name of the requireJS module to define.
- `pTemplates.javaScriptFileUrls.requireJsExp` (string), optional: The expression that defines the requireJS module.
- `pTemplates.javaScriptFileUrls.requirejs` (boolean), optional: Specify if requireJS should be loaded.
- `pTemplates.javaScriptFileUrls.jet` (boolean), optional: Specify if Oracle JET should be loaded.
- `pTemplates.javaScriptFileUrls.attrs` (object), optional: Additional attributes of the script element.

### `apex.util.getTemplateDef(pTemplateName: string)`

Get the template definition for the given template name.

**Parameters**

- `pTemplateName` (string): The name of the template.

**Returns** `object|null`: Returns the template definition or null if there is no template with the given name.


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.1 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aexjs/).
