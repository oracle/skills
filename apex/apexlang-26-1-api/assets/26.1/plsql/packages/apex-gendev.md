# APEX_GENDEV

Source: `core/modules/gendev_blueprints/wwv_bp_apexlang_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_BP_APEXLANG_API`.

Parses and validates a GENDEV Blueprint and generates an APEXlang application definition.

Full package contracts: [APEX_GENDEV](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_GENDEV.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `process_blueprint (procedure)`

```plsql
procedure process_blueprint (
    p_blueprint      in clob,
    p_parsing_log    out clob,
    p_apexlang_zip   out blob );
```

Copyright (c) 2025, 2026, Oracle and/or its affiliates. NAME wwv_bp_apexlang_api.sql DESCRIPTION Parses and validates a GENDEV Blueprint and generates an APEXlang application definition. MODIFIED (MM/DD/YYYY) asuarez 11/11/2025 - Created This procedure…

**Parameters**

- `p_blueprint`: Blueprint (clob) content to be parsed.
- `p_parsing_log`: JSON Document listing all Parsing issues.
- `p_apexlang_zip`: APEXlang zip file of application definition.
