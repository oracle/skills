---
name: apexlang-deploy
description: Deploys the application specified in APEXLang to a provided database.
---

Use `scripts/deploy-apex-app.sh <app-directory>` for a full application import when deployment is requested. It uses `SQLCL_BIN` when set or `sql` on PATH. Set exactly one of `SQLCL_CONNECTION_NAME` (a saved SQLcl connection) or `SQLCL_CONNECTION_STRING`. Prefer a saved connection to avoid exposing a password in process arguments.

Confirm the target workspace, application ID and environment before importing. Pass `--app-id <id>` and `--workspace <name>` when needed. Supporting objects are installed only when `--install-supporting-objects` is explicitly supplied for a full import. Validate the complete source with apexlang-compile before deployment; repair errors and review warnings.

For an existing application in a development environment on **APEX 26.2 or later with application MMD 26.2 or later**, pass `--app-id <id> --files <relative-file> ...` to import selected changed files. `--files` and its paths must be last; paths are relative to the application directory. Include changed dependencies explicitly. Check schema changes separately. For APEX 26.1, a 26.1 application MMD, and production, use a full import. Selected-file imports do not install supporting objects. Do not change the application's MMD version to enable partial import.

The helper checks SQLcl status and its import success marker. Report the target and selected files, any warnings, and whether import was confirmed. Successful import does not establish runtime or browser behavior.
