---
name: apex
description: Oracle APEX skills for Oracle APEX application development.
---

# APEXLang Skills

This domain contains Oracle APEX skills for Oracle APEX application development.

## How to Use This Domain

1. For release-specific APEXLang authoring, examples or APIs, start with the [apexlang-router](apexlang-router/SKILL.md).
2. For user-facing APEX design and implementation, start with [apex-ui](apex-ui/SKILL.md) and follow [apex-design-guidance](apex-design-guidance/SKILL.md). Its styling workflow checks the utility catalog after native settings and template options are chosen, for any remaining visual needs.
3. For a standalone utility-class, alias, token or stylesheet lookup, use [apex-utility-css](apex-utility-css/SKILL.md) directly. Generic lookup does not require loading the full UI workflow.
4. For APEX JavaScript or PL/SQL APIs, substitution strings, template directives, APEX URLs, or ORDS integration, use the `apexlang-MAJOR-MINOR-api` skill matching the target APEX release.
5. Read only the specific file or category you need.

## Skill Directory Structure

```text
apex/
├── SKILL.md
├── apexlang-router/
├── apexlang-compile/                              # shared; no release suffix
├── apexlang-deploy/                               # shared; no release suffix
├── apexlang-MAJOR-MINOR-inventory/                # one per supported release
├── apexlang-MAJOR-MINOR-example-applications/
├── apexlang-MAJOR-MINOR-api/
├── apex-design-guidance/                          # shared design guidance
├── apex-ui/                                       # shared UI workflow
└── apex-utility-css/                              # focused generic utility CSS workflow
```

In the tree, `MAJOR-MINOR` is a placeholder for the APEX release numbers joined by a hyphen; APEX 26.1 uses `apexlang-26-1-inventory`. The router selects release-specific skills, while compile and deploy have no version suffix and are shared across releases. API skills are also release-specific; UI, design guidance, and utility CSS are shared.

The versioned inventories, examples, and API references are organized by APEX major.minor release. Select the matching release skill and do not mix references from different releases.

## Key Starting Points

- `apex/apexlang-router/SKILL.md`
- `apex/apexlang-compile/SKILL.md`
- `apex/apexlang-deploy/SKILL.md`
- `apex/apex-ui/SKILL.md`
- `apex/apex-utility-css/SKILL.md`
- `apex/apex-design-guidance/SKILL.md`

- `apex/apexlang-26-1-api/SKILL.md`
- `apex/apexlang-26-1-example-applications/SKILL.md`
- `apex/apexlang-26-1-inventory/SKILL.md`
- `apex/apexlang-26-2-api/SKILL.md`
- `apex/apexlang-26-2-example-applications/SKILL.md`
- `apex/apexlang-26-2-inventory/SKILL.md`
