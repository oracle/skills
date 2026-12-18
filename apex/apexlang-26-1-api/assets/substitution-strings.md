# Substitution strings

Substitution syntax depends on where APEX evaluates it. Do not interchange item binds, template placeholders, and report-column substitutions.

## Forms

| Context | Form | Example |
| --- | --- | --- |
| SQL or PL/SQL bind | `:NAME` | `where id = :P1_ID` |
| PL/SQL session-state lookup | `V('NAME')`; use `NV('NAME')` for numeric values | `V('APP_USER')` |
| Direct PL/SQL global | A documented `APEX_APPLICATION.G_*` global | `APEX_APPLICATION.G_FLOW_ID` |
| Session-state substitution in static text | `&NAME.` | `&APP_PAGE_ID.` |
| Template placeholder | `#NAME#` | `#TITLE#` |
| Report column | Depends on report type: commonly `#COLUMN#`; Interactive Grid, Cards, and Maps also use `&COLUMN.` | `#ENAME#` |

These forms are context-specific. Check the built-in string's entry in the [complete APEX list](https://docs.oracle.com/en/database/oracle/apex/26.1/htmdb/using-available-built-in-substitution-strings.html) before assuming a form is supported. Quote names with special characters or case sensitivity, for example `&"ITEM-NAME".` or `#"Column Name"#`.

## Common built-ins

| Name | Meaning |
| --- | --- |
| `APP_ID`, `APP_ALIAS` | Current application identifier or workspace-unique alias. |
| `APP_PAGE_ID`, `APP_PAGE_ALIAS` | Current page identifier or alias. |
| `APP_SESSION` | Current APEX session. |
| `APP_USER` | User identity selected by the application's authentication scheme. |
| `REQUEST` | Current request value, often set by the submitted button or URL. |
| `DEBUG` | Current APEX debug mode. |
| `APP_FILES` | Application static files. Prefer this to legacy `APP_IMAGES`. |
| `WORKSPACE_FILES` | Static files shared across workspace applications. |
| `APEX_FILES` | APEX-distributed files. `IMAGE_PREFIX` is the older name. |
| `APP_VERSION` | Application version; the documented form is the template substitution `#APP_VERSION#`. |
| `APP_DATE_TIME_FORMAT`, `APP_NLS_DATE_FORMAT` | Application date/time format and database-session fallback format. |
| `APP_NLS_TIMESTAMP_FORMAT`, `APP_NLS_TIMESTAMP_TZ_FORMAT` | Application timestamp formats with session-format fallback. |
| `APP_TEXT$<MESSAGE>` | Application or system text message. For Compatibility Mode 24.2+, `&{TEXT.MSG}.` is also available. |
| `APEX$ROW_NUM` | Row number currently processed by a tabular form. |
| `APEX$ROW_STATUS` | Current form or Interactive Grid row status: created (`C`), updated (`U`), or deleted (`D`). |
| `APEX$ROW_SELECTOR` | Tabular form row selector: `X` when checked, otherwise null. |
| `APEX_CSP_DISPLAY_NONE` | APEX-managed token for the documented safe inline `display:none` exception. |
| `#MIN#`, `#MIN_DIRECTORY#` | Template substitutions for choosing a minified file suffix or `minified/` path in static-file URLs. |

The [complete built-in list](https://docs.oracle.com/en/database/oracle/apex/26.1/htmdb/using-available-built-in-substitution-strings.html) states each name's purpose and supported reference forms. Special-purpose names can be limited to one component or processing context.

## Output escaping

Append `!FILTER` before the closing delimiter when the output context requires it.

| Filter | Effect |
| --- | --- |
| `HTML` | Escapes HTML text. |
| `ATTR` | Escapes an HTML attribute value. |
| `JS` | Escapes JavaScript output; not supported for client-side substitutions. |
| `STRIPHTML` | Removes HTML tags, then escapes HTML text. |
| `RAW` | Disables escaping. Use only for trusted content that is intentionally markup. |

Examples: `&P1_NAME!HTML.`, `&P1_TITLE!ATTR.`, and `#DESCRIPTION!HTML#`. Choose the filter for the output context; do not use `RAW` to silence encoding problems. See [output escaping](https://docs.oracle.com/en/database/oracle/apex/26.1/htmdb/controlling-output-escaping-in-substitution-strings.html).

## Text messages

For Compatibility Mode 24.2 or later, use `&{TEXT.MESSAGE_NAME}.` for text messages whose names contain characters not supported by ordinary item syntax. `APP_TEXT$MESSAGE_NAME` remains a built-in form. See [substitution strings](https://docs.oracle.com/en/database/oracle/apex/26.1/htmdb/about-using-substitution-strings.html).
