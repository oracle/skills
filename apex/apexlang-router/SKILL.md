---
name: apexlang-router
description: Routes Oracle APEXLang work to release-matched inventory, examples, and APIs, plus shared design, UI, utility CSS, compile, and deploy skills.
---

# APEXLang version router

Choose skills for one target APEX release. Do not mix release-specific inventories, example applications, or API references.

For a standalone utility-class, alias, token or stylesheet lookup, use [apex-utility-css](../apex-utility-css/SKILL.md) directly. For page or flow design, use [apex-ui](../apex-ui/SKILL.md); its workflow checks the utility catalog after native settings and template options for any remaining visual needs.

## Choose a release

1. Read `mmdVersion` in `.apex/apexlang.json`. If it is unavailable, check the target APEX instance.
2. When `mmdVersion` is the only version signal, use the repository's MMD-to-APEX compatibility mapping. Match the APEX major and minor numbers, ignoring patch and build suffixes. Skill names join those numbers with hyphens: APEX `26.1` maps to `apexlang-26-1-*`.
3. If the target release cannot be determined, default to APEX 26.2 and use its matching version-specific skills.
4. If a required release-specific skill is unavailable, follow the missing-skill instructions below.

## Select task skills

- Use the matching `apexlang-MAJOR-MINOR-inventory` for component syntax and properties.
- Use the matching `apexlang-MAJOR-MINOR-example-applications` when working examples are needed.
- For APEX API work, use the matching `apexlang-MAJOR-MINOR-api` when API guidance is needed.
- Use [apex-design-guidance](../apex-design-guidance/SKILL.md) for design decisions on APEX application generation or modification. Use [apex-ui](../apex-ui/SKILL.md) for user-facing page and flow design.
- During page or flow design, use [apex-utility-css](../apex-utility-css/SKILL.md) after choosing native APEX controls, theme settings, and template options; check whether catalog utilities fit any remaining visual needs. Use it directly for standalone class, alias, token, or stylesheet lookup.
- Use [apexlang-compile](../apexlang-compile/SKILL.md) for validation and [apexlang-deploy](../apexlang-deploy/SKILL.md) for database imports. These names have no version suffix and these skills are shared across all releases.

Before proceeding, confirm each skill needed for the task is present. If a required inventory, example, API, UI, design guidance, utility CSS, compile, or deploy skill is missing, explain that the skills bundle is incomplete, name the missing skill, and wait for user input or interaction before continuing. Do not substitute a skill from another release or continue without the required skill.

## Available release skills

- [apexlang-26-1-api](../apexlang-26-1-api/SKILL.md)
- [apexlang-26-1-example-applications](../apexlang-26-1-example-applications/SKILL.md)
- [apexlang-26-1-inventory](../apexlang-26-1-inventory/SKILL.md)
- [apexlang-26-2-api](../apexlang-26-2-api/SKILL.md)
- [apexlang-26-2-example-applications](../apexlang-26-2-example-applications/SKILL.md)
- [apexlang-26-2-inventory](../apexlang-26-2-inventory/SKILL.md)
