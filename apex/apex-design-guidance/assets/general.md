# General

Use these rules for cross-cutting APEX implementation decisions that are not owned more specifically by Security, UX, Accessibility, or Navigation. This reference owns the declarative-first implementation posture and the discipline applied when custom logic is genuinely necessary. Describe durable outcomes here and leave component types, properties, events, templates, and extension details to the downstream generation workflow.

## Declarative-First Implementation

- `prefer-declarative-apex` (`preferred`): Prefer native APEX components, declarative metadata, built-in validations, Dynamic Actions, and supported plug-ins before custom JavaScript, CSS, or PL/SQL. Before introducing custom code, confirm that no suitable declarative capability applies. For PL/SQL or JavaScript, check the corresponding section of the release-matched APEX API skill for a suitable built-in API. For styling, check APEX Utility CSS for suitable classes before writing custom CSS; prefer applicable template options.

## Database-Centred Application Logic

- `keep-apex-thin` (`preferred`): Treat APEX as a thin, declarative experience over a well-defined data model and database contract. Put reusable domain logic, data access rules, and integrity enforcement in database views, packages or APIs, constraints, and other appropriate database objects rather than large inline SQL or PL/SQL blocks in APEX pages, processes, validations, or Dynamic Actions. Keep unavoidable APEX code short and orchestration-focused, and record why the database contract is insufficient. This improves maintainability and reuse, centralizes data protection and integrity, and lets the database optimize SQL and execute compiled package logic.

## Reusable Components

- `reuse-components` (`preferred`): Define a shared APEX component or database contract when multiple consumers need the same stable semantics: for example, shared LOVs, templates, template components, authorization schemes, processes, APIs, or packages. Keep the shared definition focused on its common contract and keep consumer-specific labels, layout, and behavior local. Do not create a shared abstraction solely for possible future reuse.

## Performance by Design

- `design-for-performance` (`preferred`): Make data delivery and page processing proportional to the user task. Use selective, well-predicated SQL and database-owned query logic; paginate large result sets; defer or lazy-load nonessential expensive regions; and avoid page-render, submit, Dynamic Action, or server-side processing that does not serve the current interaction. Treat performance constraints and intentionally deferred work as part of the technical contract when they materially affect the experience.

## Custom Logic and Extensions

- `constrain-custom-logic` (`required` for safety properties, otherwise `preferred`): When custom logic is necessary, keep it minimal and scoped to the requirement, use supported APEX extension points and APIs, and preserve session state, authorization, escaping, and Content Security Policy expectations. Record why the native option was insufficient. Use bind variables, constrain unavoidable dynamic SQL, use semantic HTML, and escape output for its target context.
