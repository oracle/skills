# Font APEX Icons

Resolve the APEX release, then use the matching Font APEX catalog listed here:

- APEX 26.1 and 26.2 use Font APEX 2.5.1: `assets/icons/2.5.1/font-apex-icon-index.json`

The directory is keyed by Font APEX version, so releases using the same library share one index. Do not assume another APEX release uses this catalog; if its Font APEX version is unknown or unlisted, verify it before choosing an icon.

## Where and how to use icons

Use an icon when it helps identify a destination, action, category, or status. Common placements include navigation and menu entries, buttons, region or page-item headings, and report or search results when that component exposes an icon property.

In APEXLang, icon-related property names depend on the component. For example, list entries use `imageIconCssClasses`; buttons, regions, and page items can expose `icon`; some report or search components expose fields such as `iconCssClasses`, `iconColumn`, or `iconSource`. Check the target release's `apexlang-inventory` for the exact property on the chosen component; do not assume every component has a generic `icon` field. Prefer the component's native icon property over custom HTML or CSS.

Use an exact `fa-*` token from the selected release's `icons` list; do not invent a name. Keep visible text for navigation and actions. If a control is icon-only, give it an accessible name; never rely on an icon or color alone to convey status. If the target release has no index, confirm the icon with an authoritative source for that release.

To refresh or add a catalog, use the repository generator generate-font-apex-icon-index.py with the stylesheet URL configured for that release.
