# Security

Use these rules to preserve trust boundaries throughout generated applications. This reference owns authentication, authorization, session-state protection, safe data access, context-aware output handling, and security validation. Navigation may control whether a destination is visible and UX may control how a protected or denied state is presented, but neither replaces server-side security enforcement.

## Application Data, State, and Output Protection

- `protect-generated-app-data-and-output` (`required`): Generated SQL, PL/SQL, JavaScript, HTML, URLs, and substitutions must preserve authentication, authorization, and session-state intent. Use bind variables, avoid unconstrained dynamic SQL, escape output for the correct context, and include XSS-oriented checks when user-controlled data is rendered.
