# Navigation

Use these rules to design how users move through an application. This reference owns destination lifetime, persistent and contextual hierarchy, entry and return behavior, deep linking, current-location cues, and preservation of state between surfaces. UX owns the content and visual composition inside each page.

## Destination Model and Application Hierarchy

- `define-navigation-intent` (`preferred`): Decide whether a capability is a persistent destination, contextual destination, transient task, or action before selecting an implementation. Navigation should reflect the user's task and information hierarchy, not merely expose every available feature.
- `match-destination-lifetime` (`preferred`): Use persistent navigation for durable, independently useful destinations. Use contextual navigation for related detail or follow-on work, and transient flows only for focused tasks that should return the user to their prior context.
- `organize-persistent-navigation-by-user-goal` (`preferred`): Group durable destinations around recognizable tasks or subject areas rather than database objects or implementation modules. Keep the number of top-level destinations restrained and order them by user importance or workflow, not creation sequence.
- `separate-destinations-from-actions` (`preferred`): Put independently useful places in persistent navigation and launch create, edit, approve, export, and other state-changing tasks from the context they affect. Do not promote every modal, drawer, wizard step, or row action into the application menu.
- `keep-navigation-hierarchy-shallow-and-meaningful` (`preferred`): Add a parent level only when it gives its children useful context, represents a durable destination, or helps users choose among a coherent destination family. Avoid deep nesting, empty grouping levels, and category pages that merely repeat the menu without adding orientation or choice support.
- `avoid-competing-navigation-homes` (`preferred`): Give each durable destination one primary home in the application hierarchy. Do not repeat the same destination in side navigation, navigation bar, landing cards, and unrelated menus unless each entry serves a distinct audience or entry need and still communicates one consistent meaning.
- `make-navigation-affordances-honest` (`required`): Make interactive entries visibly and semantically interactive and render unavailable, future, or informational entries as non-actions. Do not use link styling for content with no destination, and do not leave placeholder links or actions that appear functional but lead nowhere.

## Location, Labels, and Movement

- `make-location-and-path-clear` (`preferred`): Help users understand where they are, what they are viewing, and how it relates to the prior task. Do not create parallel navigation paths that compete or imply different meanings for the same destination.
- `label-navigation-in-context` (`preferred`): Use concise, user-facing destination labels that remain unambiguous in their rendered context. A short child label may rely on a visible parent for meaning, but page titles, deep-linked destinations, search results, and notifications should carry enough context to stand alone.
- `keep-current-location-state-synchronized` (`preferred`): Keep the correct persistent entry selected, expand the relevant parent path, and update page titles and location cues as users move among child destinations. Do not leave a prior page highlighted or make related destinations appear unrelated.
- `use-breadcrumbs-for-hierarchy-not-history` (`preferred`): Use breadcrumbs when they clarify a meaningful parent-child location and provide useful upward navigation. Do not treat breadcrumbs as a browser-history trail, repeat a shallow menu mechanically, or use them as the only way back to an originating result set.
- `attach-contextual-destinations-to-their-source` (`preferred`): Launch supporting detail, related records, full history, or analytical drill-down from the region, record, or summary it explains. Carry enough source context for the destination and return path to remain clear; do not make users search the global menu for a contextual follow-up.

## Context, Return, and Refresh

- `preserve-user-context` (`required` when a flow begins from a record, result set, or work queue): Preserve the user's meaningful context when they inspect, create, or complete related work. Retain applicable search terms, filters, sort, saved view, pagination or scroll position, selected record, master selection, and task location, and provide a clear return path instead of making users reconstruct their place.
- `return-transient-tasks-to-the-launch-context` (`required`): After a modal, drawer, or other transient task completes or is dismissed, return users to the surface and context that launched it. Do not redirect a short contextual edit to an unrelated landing page or leave the transient destination as though it were a durable location.
- `support-appropriate-entry` (`preferred`): Make a destination independently reachable when users need to bookmark, share, resume, or arrive there from a notification or search result. Do not require a deep link for every short-lived or context-dependent task.
- `handle-missing-or-stale-entry-context` (`required`): When a deep link, saved state, selected record, or parent context is missing, expired, unauthorized, or deleted, explain the condition and provide the nearest safe recovery path. Do not show a blank detail surface, silently select an unrelated record, or expose an internal routing error.
- `refresh-originating-data-after-dialog-save` (`required` when a dialog can change data displayed by its calling region): After a successful dialog save, refresh the calling report, list, card, detail, or summary region so the user immediately sees changed data. Prefer declarative successful-close behavior and do not refresh merely because the dialog was cancelled unless the workflow specifically requires it.

## Security and Change Control

- `separate-discoverability-from-authorization` (`required`): Navigation visibility may improve discovery but does not grant or enforce access. Record authorization requirements separately and do not treat a hidden destination as protected.
- `preserve-established-navigation` (`required` for existing-app changes): Retain confirmed navigation paths, entry points, and return behavior unless the approved change explicitly alters them. Identify affected journeys and any migration or compatibility risk before changing an established hierarchy.
