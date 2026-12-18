---
name: apex-ui
description: Plan or improve Oracle APEX pages and user-facing flows. Use for hierarchy, navigation, interactions, states, themes, responsive behavior, accessible visual design, and coordinating supported utility CSS; use apex-utility-css directly for isolated class lookup.
---

# APEX UI

Use this skill for user-facing Oracle APEX work, whether implementation is authored in APEXLang or another APEX workflow. It coordinates design guidance and version-matched evidence; it does not define APEXLang syntax or exact component properties.

For class/alias/token lookup or stylesheet verification only, use [APEX Utility CSS](../apex-utility-css/SKILL.md) directly without running this page/flow workflow. Actual composition, interaction or accessibility decisions still require the design guidance below.

## Workflow

1. Resolve the target APEX release from the application or runtime. For APEXLang work, use the supported-version mapping to select the matching inventory. If the target remains unknown, ask before producing version-specific implementation.
2. Read [apex-design-guidance](../apex-design-guidance/SKILL.md) and follow its required five-reference reading before making design decisions.
3. Capture the user task, audience, content, main action, navigation, and important states in a concise run-local brief.
4. Select evidence from the matching release's complete application examples skill. Prefer complete applications with recorded compile validation; keep the application context when studying or adapting a page.
5. Choose native APEX and Universal Theme capabilities first. For APEXLang, follow `application.apx`'s `userInterface.currentTheme` to the theme declaration and read its `baseTheme`. For other APEX workflows, use the active Universal Theme version. Read only the matching template options and slots index: [`ut-24.2`](assets/template-options/24.2/index.md) or [`ut-26.1`, `ut-26.2`](assets/template-options/26.1-26.2/index.md). For other versions or a custom theme, verify the theme's own definitions. Choose the component's template first, then select at most one option per group.
   - When a documented template option and a utility class provide the same styling, prefer the template option. Use utility classes for styling needs the selected options cannot express.
   - For user-facing UI generation or modification, read [APEX Utility CSS](../apex-utility-css/SKILL.md) after these native choices and inspect catalog categories relevant to the requested styling, such as spacing, layout, alignment, responsive behavior, typography, or visibility. Apply a catalog-supported class through the correct CSS Classes property when it fits. If the task has no matching styling need, do not force a class.
   - For APEXLang, use the matching APEX release placement reference and apply a verified class through the intended component's `appearance.cssClasses` property. For other APEX workflows, use the matching Page Designer CSS Classes setting. Verify the class in the target stylesheet when available; report it as unverified when runtime assets cannot be checked. Do not invent utility classes or theme tokens.
   - For app-wide style selection, consult [built-in Universal Theme styles](assets/theme-styles.md) for the target release and verify the style is available in the application's theme.
   - Use supported theme settings for app-wide changes. A catalog-listed utility applied through a supported CSS Classes setting is APEX configuration; handwritten CSS follows the [custom CSS approval rule](../apex-utility-css/SKILL.md#styling-choices-and-approval).
   - For APEXLang, preserve or adapt the complete release-matched theme and style files from a validated example. A `currentTheme` reference alone does not establish the CSS and JavaScript asset URLs, active theme style, template defaults, icon library, or file prefix; verify the source files exist before compiling.
   - For each child component's `layout.slot`, inspect the selected parent page or region template's catalog page and use its Slot value, such as `breadcrumbBar`, where it supports that child. Verify the property and applicable values with the release-matched inventory and compiler diagnostics. Custom templates and template-component plugins can define their own slots.
   - Theme Roller is the live CSS editor in the App Builder Developer Toolbar, not an APEXLang generation step. Use it only when App Builder runtime access is available and the active style defines the input parameter files Theme Roller needs; otherwise select or configure the style in APEXLang source. Add `themeRollerAttributes` only when that interactive workflow is required.

6. Select icons only from the exact APEX release index described in [icon use](assets/icons.md). Keep accessible text and status cues; an icon does not replace a label.
7. For APEXLang output, use that release's apexlang-inventory for legal structures and properties, then compile the complete application with apexlang-compile. Use diagnostics to repair real defects while preserving requested behavior; do not use compiler retries to discover property names. Deploy only when explicitly requested.
8. Report design assumptions and separate source generation, compile, import/deploy, and runtime evidence.

Use apex-patterns if it is present in the target environment. This skill does not require a pattern library or duplicate its pattern rules.

When UI implementation needs APEX-specific JavaScript or PL/SQL APIs, substitutions, template directives, or URL construction, consult the `apexlang-MAJOR-MINOR-api` skill matching the target APEX release.
