# APEX URLs and navigation

APEX supports Friendly URL Syntax and the legacy `f?p=` form. Applications created in APEX 20.1 or later use Friendly URLs by default. Use the syntax configured by the target application; see [Understanding URL Syntax](https://docs.oracle.com/en/database/oracle/apex/26.1/htmdb/understanding-url-syntax.html).

## Build URLs

- In SQL or PL/SQL, prefer `APEX_PAGE.GET_URL` for links to APEX pages. It accepts application/page identifiers or aliases, session, request, cache clearing, item/value pairs, and URL options. Confirm the exact signature in the [release's APEX API Reference](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/).
- In browser JavaScript, use the documented `apex.navigation` APIs for redirects and dialogs; see the matching release's generated [JavaScript API reference](26.1/javascript/index.md) and official API reference.
- `APEX_UTIL.PREPARE_URL` remains relevant to existing applications. Prefer the clearer `APEX_PAGE.GET_URL` form for new code when it meets the target release's needs.

The classic `f?p=` form is:

```text
f?p=App:Page:Session:Request:Debug:ClearCache:Items:Values:PrinterFriendly
```

Do not concatenate untrusted input into URLs. Use the APEX URL API so checksums and modal-page behavior are handled for the application context. Pass only intended page items and values, and keep authorization checks on the destination page.

## Page items and session state

Use `p_items` and `p_values` with the URL API for target-page session state. In SQL and PL/SQL, use bind variables for submitted page items. Bind the item in Ajax calls through the documented `pageItems` option and configure Items to Submit/Return as required; do not assume the browser's unsent item value is current on the server.
