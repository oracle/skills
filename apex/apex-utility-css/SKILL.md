---
name: apex-utility-css
description: Look up Oracle APEX utility CSS classes, aliases, responsive variants, and tokens; find where to apply them; or verify them in a target runtime. Use during apex-ui styling decisions after native settings and template options, and use directly for isolated lookups.
---

# APEX Utility CSS

Identify the styling intent, rendered element, and APEX surface. Preserve accessible names and interaction semantics.

For page or flow design, use this skill as part of the `apex-ui` styling workflow after selecting native settings and template options. Check the catalog for any remaining visual need before deciding that no supported utility applies. Do not force a class when the catalog has no suitable match.

## Styling choices and approval

Use native component settings and documented template options for supported component styling and structure. When a documented template option and a utility class provide the same styling, prefer the template option; use verified utilities for element-level needs the options cannot express. Use supported theme settings for app-wide changes. A catalog-listed utility applied through a supported CSS Classes setting is APEX configuration; it does not require handwritten CSS approval. Apply supported changes even when they cover only part of the request.

If any remaining change requires handwritten CSS, explain the gap and get explicit user approval before creating, editing, or activating that CSS. This includes editing an active stylesheet, adding inline styles, using Theme Roller's Custom CSS field, and restoring or relinking CSS from a backup or export. Supported theme settings are native configuration even when APEX generates CSS from them. A request for a visual outcome alone does not authorize handwritten CSS. Proceed within scope when the user has already explicitly authorized the CSS change.

## Look up utilities

Check the [catalog manifest](assets/catalog/manifest.json) for the utility catalog version. The versioned placement references describe where a class is emitted for an APEX major.minor release and template. Check the target runtime's assets separately for the selector that styles that element.

- For a known class, alias, or token, search the catalog rows directly from this skill's directory. Verify the exact field and resolve aliases to their canonical class.

  ```sh
  rg -n -F -- 'u-p-4' assets/catalog/utilities
  rg -n -F -- '--u-space-4|' assets/catalog/tokens
  ```

- For styling intent, use the [catalog index](assets/catalog/index.md) and read the relevant detail file. The index defines the row formats, defaults, and stylesheet requirements. Use recorded class names and responsive variants. Refresh this offline catalog only through the repository generator.

## Place a utility class

For APEXLang styling edits, apply verified utilities through the component or row item's CSS Classes property.

For HTML, put the selected utility classes in the intended element's `class` attribute; no APEX placement lookup is needed. For an APEX property-placement question, identify the app's APEX major.minor release, active Universal Theme `baseTheme`, component or bundled variant, and selected template. Consult the small [usage index](assets/catalog/usage/index.md) to select the matching release, then search only that release file for the component and template; read the relevant entries and their surrounding guidance rather than the whole file. Resolve the Builder location and APEXLang path by component type and property identity, not label alone. Check the selected template's source hook. If the release, component, or template is absent, or its target is marked unverified, report the placement as unverified. The usage reference covers `appearance.cssClasses`; verify other properties or markup separately.

## Verify a deployment

Identify the target APEX and theme versions. Before using a utility, confirm its exact selector in the stylesheet loaded by the target page. Treat a missing selector as a gap in utility coverage. Confirm that an extended variant's stylesheet is loaded before using it. Inspect computed styles on the intended element after applying the utility. Check relevant tokens, breakpoints, writing direction, and winning declarations.

If the target stylesheet is inaccessible, use version-matched source or a stock Oracle stylesheet resolved from theme evidence. Report the checked asset's version and URL when available. Distinguish documented support, selector presence or absence in the checked asset, and computed-style confirmation. Mark runtime behavior unverified when only source or documentation is available.
