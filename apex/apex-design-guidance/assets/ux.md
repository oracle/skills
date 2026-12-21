# UX

Use these rules to turn functional intent into coherent APEX experiences. This reference owns page-composition decisions, within-page structure, visual hierarchy, component roles, and interaction presentation. Navigation owns destination lifetime, application hierarchy, movement between pages, entry and return behavior, and preservation of context. These rules describe user outcomes rather than concrete templates, slots, properties, or plugin configuration; preserve their intent when the downstream generation workflow resolves the exact implementation.

## Design From the User Task

- `start-with-the-primary-user-task` (`preferred`): State the page's primary task or decision in one sentence before choosing components. Select the page family, information hierarchy, actions, and density around that task rather than around the available tables, columns, or APEX components.
- `compose-focused-pages` (`preferred`): Compose each page around a coherent user task or decision. Split unrelated workflows, reports, charts, and forms into focused pages, tabs, drill-downs, or task-specific flows.
- `design-complete-user-journeys` (`preferred`, with context preservation governed by Navigation): Design the path into a page, the work performed there, the resulting feedback, and the return or follow-on path as one experience. A locally attractive page is not successful if users lose their filters, selection, record context, or understanding of what changed when they leave it.
- `separate-orientation-from-operation` (`preferred`): Use a landing or category page to orient users and expose a small number of meaningful destinations. Do not treat a landing page as a dashboard by default, and do not reproduce the full navigation tree as a wall of cards. Use a dashboard only when users need to monitor status, spot exceptions, understand change, or decide where to focus.
- `select-the-smallest-suitable-composition` (`preferred`): Use the least complex composition that completely supports the task. Add panes, tabs, charts, filters, dialogs, or wizard steps only when each addition makes an important decision or workflow materially easier.
- `implement-complete-operational-surfaces` (`required`): When a requirement calls for a report, search, dashboard, form, detail view, administration surface, or workflow, the generated surface must contain the data, controls, actions, state, validation, feedback, and security needed for its stated role. A page title, region label, empty container, or static-content placeholder does not implement an operational surface.

### Page Composition Selection

| Primary user need | Default composition | Use when | Avoid when |
| --- | --- | --- | --- |
| Orient and choose a destination | Landing page or task hub | Users need a clear starting point and a few durable paths organized by goal | Users already have a frequent operational task that should open directly |
| Monitor and prioritize | Simple or advanced dashboard | Users need status, exceptions, trends, comparisons, or clear follow-up paths | The task is primarily record browsing, data entry, or inspection of one item |
| Find and compare records | Faceted Search paired with Cards, Smart Filters with a compatible modern result region, Cards, or Interactive Report | Users need to search, narrow, compare, and open records | Users already know the target record or need a focused editing flow |
| Inspect one record | Summary detail or full detail | Users need identity, state, key facts, related information, and next actions for one item | Users need cross-record comparison, bulk work, or a long guided process |
| Create or change information | Focused page form, drawer or dialog, sectioned form, wizard, or bulk-edit flow | The composition matches the amount of data, need for context, dependencies, and consequences | The interaction is primarily read-only or comparative |
| Work across related levels | Split view, stacked master-detail, drill-down, related-record, or hierarchy composition | Users need to retain a parent selection while reviewing or changing dependent information | The relationship is incidental or the detail requires an independent full-page task |

## Page Composition and Visual Hierarchy

- `establish-a-page-hierarchy` (`preferred`): Arrange the page so the first scan answers, in order, "Where am I?", "What am I looking at?", "What matters now?", and "What can I do next?" Put page identity and concise context first, decision-relevant summary content next, supporting detail after that, and history or low-frequency utilities later.
- `make-one-region-visually-dominant` (`preferred`): Give the page's primary work or decision surface clear visual priority. Supporting metrics, charts, lists, help, and utilities must not compete with it through equal size, weight, color, or placement.
- `place-content-by-decision-priority` (`preferred`): Order regions and fields by the sequence of decisions users make, not by database column order or implementation convenience. Put the most important content in the natural reading path and move secondary material into subordinate regions, tabs, collapsible sections, side areas, or drill-down pages.
- `manage-layout-density` (`preferred`): Keep layouts scannable through clear grouping, predictable reading order, sufficient whitespace, and restrained row density. Use additional rows, tabs, subpages, or drill-downs when labels, values, legends, columns, or primary actions become difficult to scan.
- `use-space-to-express-relationships` (`preferred`): Use proximity, alignment, consistent widths, and whitespace to show which title, value, action, or help text belongs to which region. Avoid decorative containers around every small element; add boundaries only when they clarify grouping or interaction.
- `keep-summary-content-concise` (`preferred`): Summary regions should contain only the facts, metrics, states, and narrative needed for the next decision. Move extensive attributes, history, and related records to their appropriate detail surfaces.
- `design-responsive-compositions` (`required` when the app supports multiple viewport sizes): Define which regions remain first, stack, collapse, move, or become independently reachable as space narrows. Preserve task order and action clarity on small screens; do not rely on a wide multi-column arrangement remaining intact.
- `use-visual-design-restraint` (`preferred`): Use theme defaults and restrained visual emphasis so pages remain calm, consistent, and task-focused. Use color for meaning, status, or hierarchy rather than decoration, and avoid competing high-emphasis regions, excessive badges, gratuitous shadows, or dense iconography.
- `vary-layouts-by-task-and-information-shape` (`preferred`): Give the application a consistent design language while allowing each page family to have a task-appropriate silhouette. A dashboard may use an overview-first metric and insight grid, a browse page a filter-and-results composition, a detail page a strong identity and section hierarchy, a form a focused completion sequence, and a work surface a balanced master-detail arrangement. Do not force every feature into the same title, card row, and full-width report skeleton.
- `choose-compositional-variety-purposefully` (`preferred`): Choose among full-width, contained, split, sidebar, multi-column, tabbed, and drill-down compositions according to reading order, comparison needs, content density, and continuity of context. Create variety through meaningful arrangement and emphasis, not arbitrary color, decoration, or random template changes.
- `keep-sibling-compositions-consistent` (`preferred`): Pages that support the same kind of task should reuse the same composition grammar, semantic mappings, action placement, density, and responsive behavior. Introduce a different composition when the task or information shape changes materially; avoid both mechanical sameness across unlike tasks and novelty for its own sake.
- `avoid-visible-design-documentation` (`preferred`): Production pages should not explain their own composition or contain tutorial copy merely because an AI generated them. Show concise, task-specific guidance only when users need it to succeed. Keep implementation rationale in metadata or developer documentation.

## Actions, Labels, and Feedback

- `maintain-one-primary-action` (`preferred`): A page or focused dialog should normally have one visually dominant action representing the most important valid next step. Use a clear domain verb, keep common secondary actions visibly subordinate, and do not present several actions with equal emphasis.
- `place-actions-with-their-scope` (`preferred`): Place page-level actions with the page title or primary context, region-level actions in the related region header or action area, row actions on the row, and form completion actions together in a consistent footer or action area. Do not make users infer which data an action affects.
- `give-each-action-one-home` (`preferred`): Give an action one predictable primary location based on its scope and frequency. Do not repeat the same action in the page header, side action list, region header, row, and overflow menu unless the repeated entry serves a distinct, evidence-backed workflow need.
- `use-overflow-for-lower-frequency-actions` (`preferred`): Put optional, administrative, destructive, export, duplicate, or infrequent actions in a logically ordered overflow menu when persistent display would compete with the primary task. Never hide the primary task in overflow.
- `separate-back-cancel-and-forward-actions` (`preferred`): Visually and spatially distinguish Back or Cancel from actions that submit, save, advance, or cause side effects. Preserve a clear dismissal path for transient flows and avoid ambiguous button groups.
- `label-actions-by-outcome` (`required`): Use concise labels that describe the result, such as "Save Changes", "Assign Owner", or "Add Comment". Do not use vague labels such as "Go", "Submit", "Yes", or "Action" when a clearer outcome is available. Generic catalog labels such as "Primary Action" are placeholders and must become domain-specific in real applications.
- `label-content-by-purpose` (`preferred`): Use page, region, field, filter, column, and navigation labels that match the user's vocabulary and interaction goal. Avoid leaking schema names, implementation terms, abbreviations unfamiliar to users, or redundant headings.
- `communicate-action-state-and-result` (`required`): Prevent accidental repeat submission, show progress for perceptible waits, place validation feedback where users can act on it, and confirm successful or failed outcomes in language that explains what happened. Keep the user's entered data and context when correction is possible.
- `confirm-high-consequence-actions` (`required`): For destructive, irreversible, broad-scope, or security-sensitive changes, make the target and consequence explicit and require proportionate confirmation. Do not use confirmation for routine, easily reversible actions.

## Dashboards and Analytical Surfaces

- `use-dashboards-for-monitoring-and-prioritization` (`preferred`): Build a dashboard when users need to understand status, monitor progress, identify exceptions, compare signals, or decide where to focus. A dashboard is an overview and decision surface, not a decorative collection of every available metric and chart.
- `compose-dashboards-overview-first` (`preferred`): Lead with a concise title and context, then a small group of the highest-priority comparable measures, followed by the few visual or list summaries needed to explain change, composition, exceptions, or follow-up work. Keep supporting detail subordinate and provide intentional drill-down paths.
- `limit-and-align-key-metrics` (`preferred`): Use a small set of comparable KPIs, generally two to four in one group. Make units, periods, targets, and trend direction explicit and consistent. Do not mix unrelated measures merely to fill a row.
- `choose-charts-by-comparison-task` (`preferred`): Choose a visualization only when it makes the intended comparison easier than a number, compact list, or table.
  - Use a line or area chart for change over an ordered period when direction and shape matter.
  - Use bars for magnitude or rank across a limited set of categories.
  - Use a part-to-whole chart only for a few meaningful categories when approximate proportion matters more than precise comparison.
  - Use a staged or funnel-like chart only when categories form a real ordered progression or hierarchy.
  - Use a bubble or other multidimensional plot only when users need to see clusters, outliers, or tradeoffs across multiple measures and the size encoding has a clear meaning.
  - Use a radar-style comparison only for a small set of common dimensions where the shape of strengths and gaps is meaningful.
  - Use a specialized financial chart only when its domain measures are part of the actual task; never use specialized charts as general dashboard decoration.
- `keep-analytical-views-readable` (`preferred`): Limit series, categories, labels, legends, and simultaneous visual encodings. Use consistent time ranges, units, colors, and category order across related charts. Prefer direct, decision-relevant titles over generic labels such as "Chart 1".
- `pair-summaries-with-follow-up` (`preferred`): When users are likely to inspect the data behind a metric, chart, status list, or summary, provide a region-level detail path visually attached to that region. Use a text action for a common follow-up, an icon action for a lower-emphasis path, and no action when drill-down would distract or has no useful destination.
- `do-not-turn-dashboards-into-report-pages` (`preferred`): Keep operational rows and status lists short and prioritized. Use a dedicated browse, report, or detail page when users need extensive columns, complex filtering, full history, or sustained analysis.

## Browse, Search, and Reports

- `choose-the-result-presentation-by-comparison-need` (`preferred`): Use cards when imagery, category, status, and a concise description support visual recognition; use content rows when users need denser scan-first comparison with consistent metadata; use an interactive report when users need tabular precision, sorting, filtering, grouping, saved views, or column-based analysis.
- `make-search-state-legible` (`preferred`): Keep the search context, result count, active filters, and clear/reset controls visually associated with the result set and update them as filtering changes. Users should understand why they are seeing the current results without reconstructing filter state.
- `design-facets-for-decisions` (`preferred`): Include only meaningful filtering dimensions, order broad or frequent filters first, and group controls only when they represent one coherent dimension. Avoid exposing a facet for every available column or presenting low-value filters that do not change what users decide to inspect.
- `keep-result-items-consistent` (`preferred`): Map the same semantic role to the same location in every card or content row. Use title, overline or category, description, metadata, date, icon, and badge selectively to support comparison; do not turn each item into a miniature detail page.
- `provide-one-clear-detail-path` (`preferred`): Give each result one predictable primary path to its detail. Use additional row actions only when they are frequent, safe, and clearly scoped; avoid multiple competing links inside one result item.
- `curate-report-columns-and-defaults` (`preferred`): Include only columns needed for identification, comparison, prioritization, and common follow-up. Use readable labels and scan-friendly formats, place the most useful columns first, keep row actions stable, and define a focused default report rather than exposing every database field.

## Item Detail Pages

- `compose-item-details-scan-first` (`preferred`): Present one record in this order: identity and current state, primary and secondary actions, concise summary, key facts, supporting details, related information, and recent activity. Change the order only when the user's decision sequence clearly requires it.
- `keep-key-context-near-item-identity` (`preferred`): Place the few facts needed for immediate assessment—such as owner, classification, status, impact, recency, or target timing—near the item title. Do not reproduce a full attribute report in the header.
- `use-summary-detail-for-focused-inspection` (`preferred`): Use a compact summary page when users need a scan-first view of one item and a small number of clear next actions. Keep the overview visually dominant and use concise narrative context alongside logically grouped attributes.
- `use-full-detail-for-deeper-related-work` (`preferred`): Use a sectioned or tabbed full-detail page when the item has substantial related records, files, people, comments, history, or specialized actions. Organize sections by user goal, not by table, and keep an overview available so users do not lose the record's identity and state.
- `group-attributes-by-decision` (`preferred`): Group related value-and-label pairs and order them by the decisions users make. Use separate groups for genuinely distinct concepts such as classification, ownership, and timing; do not create a separate region for every few fields.
- `keep-related-information-as-navigation-or-summary` (`preferred`): Use concise related-content rows with meaningful counts or descriptions to expose follow-on areas. Move extensive related data into a full report, dedicated tab, or related page instead of expanding the overview indefinitely.
- `design-activity-for-meaningful-scanning` (`preferred`): Make each event title carry its useful payload, such as the new state, file name, comment, or decision. Use supporting text for author, previous value, or other context. Give important events more emphasis and low-detail history less; do not render every event with identical visual weight.
- `limit-item-level-metrics` (`preferred`): Show only measures that help users assess the current item, generally two to four. Keep their importance and units comparable and omit metrics that do not influence a decision.

## Forms, Dialogs, Drawers, and Guided Entry

- `match-form-container-to-task-complexity` (`preferred`): Choose the entry composition from the amount of data, dependencies, need for surrounding context, consequences, and user confidence.
  - Use a focused page form for a small to moderate set of values that users can complete in one pass.
  - Use a modal dialog or drawer for a short create or edit task that should preserve the originating browse or work context.
  - Use a sectioned form when one-page completion is still appropriate but fields fall into several meaningful groups.
  - Use a wizard when steps have a real sequence, later choices depend on earlier ones, or review before commitment materially improves confidence.
  - Use a bulk-edit flow when one change applies to multiple selected records and the scope, exceptions, impact, and confirmation can be made explicit.
- `keep-transient-forms-short` (`preferred`): Limit a dialog or drawer to fields and help required for the immediate task. Do not place a long form, deep navigation, large report, or multi-step workflow inside a constrained transient surface.
- `order-fields-by-completion-flow` (`preferred`): Put identifying and decision-driving fields first, reveal dependent fields when relevant, and group supporting details afterward. Do not use database column order as the form layout.
- `use-progressive-disclosure-in-forms` (`preferred`): Hide or defer advanced, conditional, and rarely changed fields until they apply, while keeping required information and the consequences of choices discoverable. Do not use collapsed sections to conceal validation errors or essential context.
- `keep-help-close-and-proportionate` (`preferred`): Use concise labels, placeholders only for examples or format hints, and short inline help for information needed at the field or section. Put longer user guidance in page help or linked documentation. Never use placeholder text as the only label.
- `make-validation-actionable` (`required`): Validate at a useful time, identify the affected field or section, explain how to correct the problem, preserve entered values, and move focus or attention to the error appropriately. Use page-level summaries for multiple errors while keeping field-level messages near their inputs.
- `make-form-completion-and-dismissal-clear` (`required`): Keep the primary completion action visually distinct, provide an explicit Cancel or Close path, and warn before discarding meaningful unsaved changes when appropriate. Apply Navigation's return-context and originating-data refresh rules after a transient edit.

## Master-Detail and Work Surfaces

- `use-master-detail-to-preserve-related-context` (`preferred`): Use a master-detail composition when users repeatedly select a parent or queue item and inspect, compare, or change dependent information. Keep the current master identity and selection obvious while details change.
- `choose-the-master-detail-variant-by-work-style` (`preferred`): Use split view for rapid review or triage across a list; stacked grids for structured parent-child data maintenance; drill-down when detail needs more space or focus; related-record sections when one parent remains primary; and hierarchy navigation when users move through meaningful parent-child levels.
- `balance-master-and-detail-space` (`preferred`): Give the master surface enough information to identify and prioritize records and give the detail surface enough space to complete its task. Avoid a split view when either side becomes unusably narrow or when the detail behaves like a complete independent application.
- `synchronize-selection-and-detail` (`required`): Make selected state unmistakable, load the matching detail predictably, handle no selection and deleted or unavailable records gracefully, and refresh both sides after changes that affect identity, status, ordering, or membership.
- `support-efficient-sequential-work` (`preferred`): For queues, inboxes, and triage surfaces, keep filters and selection stable, make next and previous movement predictable, and avoid returning users to the top of the list after each action.

## Semantic Presentation and Component Mapping

- `map-component-attributes-by-meaning` (`required`): Treat sample query column names as replaceable but preserve the semantic role of every mapping. A title, description, badge, state, icon, link, label, and date must receive data that fulfills that role; do not map fields merely because their types are compatible.
- `keep-semantic-attribute-groups-consistent` (`required`): When a component combines related attributes such as badge value, state, label, and icon, ensure they tell one coherent story. A positive value must not use a danger state or contradictory icon, and a status label must not disagree with its styling.
- `use-supported-semantic-states` (`required`): Use supported APEX semantic states intentionally for outcomes such as success, danger, warning, and information. Treat these as meaning, not arbitrary color choices, and always provide a text or semantic cue in addition to color.
- `format-values-for-scanning` (`preferred`): Use consistent locale-appropriate formats for numbers, dates, times, percentages, durations, currency, and units within a region and across comparable regions. Use separators and precision that support the decision; avoid false precision and unexplained abbreviations.
- `use-relative-time-selectively` (`preferred`): Use relative time when recency is the decision-relevant fact and provide an exact date where needed. Use explicit dates when deadlines, audit history, compliance, or cross-record comparison requires precision.
- `keep-selection-controls-consistent` (`preferred`): For equivalent bounded choices, use the same single-value or multi-value control style across the application. Default to standard APEX primary selection controls; use a specialized control only when its distinct interaction is needed, such as free-text entry, a large searched list, always-visible options, or ordered selection.
- `use-approved-font-apex-icons` (`preferred`, with accessibility requirements treated as `required`): Use icons from the shipped Font APEX catalog; do not invent `fa-*` classes. If a requested icon is absent, choose the nearest approved icon or require an explicit custom icon library or asset path. Never rely on icon shape or color alone, and give icon-only controls meaningful accessible names.
- `scope-custom-visual-code` (`required`): When custom CSS is necessary, add a component- or region-specific class and scope every selector beneath it. Name the class for the affected component or region rather than the visual tweak, include a short rationale comment, and verify that the rule does not unintentionally change other Universal Theme components or responsive states.

## Empty, Loading, Error, and Completion States

- `design-all-meaningful-states` (`required`): Define initial, loading, populated, filtered-empty, truly empty, validation-error, permission-denied, general-error, success, and stale-data states wherever they can occur. Do not evaluate a page only with ideal sample data.
- `make-empty-states-specific` (`preferred`): Distinguish "no records exist" from "no records match these filters." Explain the state briefly and offer the next useful action, such as creating a record, clearing filters, changing scope, or returning to a parent context, when the user is authorized to do so.
- `preserve-layout-during-loading` (`preferred`): Keep titles, filters, and stable context available while data loads, avoid disruptive page reflow, and show progress proportionate to the wait. Do not leave an interactive-looking region blank with no status.
- `recover-from-errors-in-context` (`required`): Explain what failed in user terms, preserve recoverable input and selection, and provide an appropriate retry, correction, or return path. Do not expose database errors, stack traces, internal identifiers, or implementation details as user-facing feedback.

## Reusable Pattern Documentation

- `annotate-reusable-pattern-pages` (`preferred` for catalogs, templates, and reusable references): Use Page Help to record the page purpose, when to use the pattern, when to avoid it, and the hierarchy or behavior that adaptations must preserve. Use component Comments to record intent, pattern role, semantic data mappings, action hierarchy, and any necessary custom behavior.
- `keep-annotations-at-the-right-scope` (`preferred`): Document shared conventions once, annotate representative repeated actions once unless behavior differs, and keep comments focused on durable design intent rather than implementation trivia. Do not duplicate the same guidance across every similar region or button.
- `separate-user-help-from-agent-guidance` (`preferred`): In production applications, Page Help and inline help should serve the user's task; keep agent-facing adaptation guidance in component comments or developer-facing artifacts. In a pattern catalog explicitly intended for humans and agents, Page Help may include both when they are clearly distinguished.
- `adapt-patterns-semantically` (`required`): Preserve the pattern's task, hierarchy, component roles, action emphasis, and meaning of mapped attributes while replacing sample data, generic labels, and domain-neutral copy. Do not copy sample column names, placeholder actions, or decorative elements as if they were requirements.

## UX Validation Questions

- `evaluate-the-composed-experience` (`preferred`): Before handoff, review the rendered page or the strongest available structural evidence and answer all applicable questions:
  - Can the primary task and dominant region be identified within one scan?
  - Does the first screen contain the identity, status, summary, or controls needed to begin?
  - Is there normally one obvious primary action, with secondary and overflow actions correctly subordinate and scoped?
  - Are labels domain-specific, concise, and outcome-oriented?
  - Does every metric, chart, filter, card field, report column, badge, and icon support a real decision?
  - Are related regions grouped and ordered by user intent rather than data model order?
  - Do distinct page families have task-appropriate silhouettes, or has one familiar layout been repeated mechanically across unlike tasks?
  - Do browse-to-detail, dialog, save, cancel, and return flows satisfy Navigation's context, return, and refresh rules?
  - Are empty, loading, success, validation, and failure states usable and specific?
  - Does the hierarchy survive narrow viewports, keyboard use, zoom, long labels, and realistic data lengths?
  - Is custom visual code scoped, necessary, and consistent with the target theme?
