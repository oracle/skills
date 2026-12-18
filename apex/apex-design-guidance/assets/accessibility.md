# Accessibility

Use these rules to make generated APEX experiences perceivable, operable, understandable, and robust for people with different access needs. This reference owns conformance expectations, semantic structure, accessible names and descriptions, keyboard interaction, focus behavior, and assistive-technology communication. UX owns page composition and visual hierarchy, while Navigation owns destination structure and movement; both must satisfy the accessibility obligations defined here.

## Standards and Interaction Semantics

- `adhere-to-wcag-22` (`required`): Generated user-facing applications must satisfy applicable WCAG 2.2 Level AA expectations for semantics, focus, labels, contrast, keyboard support, and status feedback.
- `adhere-to-wai-aria-apg` (`required` when custom or composite interaction is used): Follow WAI-ARIA Authoring Practices for accessible names and descriptions, roles, states, properties, focus movement, and keyboard interaction. Prefer native HTML and APEX semantics where they already solve the problem.

## Accessible Names and Descriptions

- `accessible-names-do-not-repeat-semantics` (`preferred`): Accessible names should describe purpose or content without repeating the rendered role, control type, landmark type, or state. Determine the actual rendered semantics first; domain terms, APEX component names, and named pattern exemplars are not automatically redundant.
