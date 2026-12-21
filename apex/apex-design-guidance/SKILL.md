---
name: apex-design-guidance
description: Apply shared design guidance before APEX application generation or changes to page composition, interactions, security, accessibility, or navigation. Pure utility-class/token lookup and stylesheet verification belong to apex-utility-css.
---

# APEX Design Guidance

This skill owns the shared design guidance for generative application development. Invoke it whenever a workflow makes a design decision, including technical requirements, application contracts, APEXlang generation, existing-app changes, targeted component changes, and validation-driven repair that changes a user journey, component role, or composition.

Pure class/alias/token lookup and stylesheet verification are not experience-design decisions and do not require this workflow. If the task changes composition, interaction, navigation, security or accessibility behavior, apply the full guidance below; utility use does not waive those obligations.

Accept consultation from any caller that supplies the user task, relevant schema facts, and decision scope. Do not require a handoff, workflow stage, downstream consumer, or evidence boundary. Return missing or conflicting inputs directly to the caller.

## Global Guidance

Before any design decision, read all files below in full.

- [General](assets/general.md)
- [Security](assets/security.md)
- [UX](assets/ux.md)
- [Accessibility](assets/accessibility.md)
- [Navigation](assets/navigation.md)

These are cross-cutting design rules, not concrete implementation material. Keep them separate from component configuration details.

Each rule has one of three priorities:

- `required`: Must be satisfied. Surface conflicts instead of weakening the rule.
- `preferred`: Use by default. An explicit requirement or more suitable design choice may override it when the reason is clear.
- `advisory`: Apply when it improves the result and no stronger rule governs.

When an implementation constraint conflicts with global guidance, a required global rule always wins. A preferred global rule may be overridden only by an explicit requirement or a more applicable design choice; record the exception for downstream generation or validation.

## Experience Composition

Choose and describe the appropriate user-facing composition: for example, a discovery surface, editable record flow, dashboard, workspace, administration flow, or dialog interaction. State the component roles, user action, navigation or refresh behavior, and applicable security and accessibility obligations. This skill supplies normative guidance and composition constraints; pattern selection and exact implementation details remain with the caller and version-matched APEXLang skills.

Prefer declarative behavior over custom code. Do not encode child types, property IDs, required columns, plugin topology, events, slots, template options, or component configuration in this skill's output.


## Handoff

Return a concise run-local design summary to the calling workflow. Do not create a separate durable design artifact or alter the accepted specifications. Include:

- The selected experience composition and primary user task.
- Applicable required and preferred guidance rule identifiers with their concrete implementation consequences.
- Component roles, action hierarchy, navigation, return, refresh, and meaningful page states.
- Security, accessibility, responsive, and error-feedback obligations.
- Any preferred-rule exception and the requirement or stronger design reason that justifies it.
- Any unresolved evidence gap that prevents a safe design decision.

Downstream APEXLang work must apply this run-local summary as inherited design guidance while continuing to treat the Functional and Technical Requirements as authoritative. Resolve exact components and properties from the matching apexlang-inventory and use apexlang-compile to validate syntax.
