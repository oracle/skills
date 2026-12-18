---
name: apexlang-compile
description: Provides access to the APEXLang compiler to build and validate an application from a given file tree.
---

Run `scripts/validate-apex-app.sh <app-directory>` against the complete APEXLang application. It uses `SQLCL_BIN` when set, otherwise `sql` on PATH, starts SQLcl with `/nolog`, and checks for the validation success marker. APEX 26.1 and later are supported.

Use the matching inventory and the reported file, line and diagnostic to repair errors. Review warnings separately; successful compilation does not establish that deployment or runtime behavior succeeded. SQLcl does not provide `apex validate -files`: validate the whole application even when changing one page. Do not deploy unless requested.
