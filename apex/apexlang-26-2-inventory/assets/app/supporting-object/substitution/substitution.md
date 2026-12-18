# substitution

- componentType: `substitution`
- identifierRequired: true
- identifierProperty: `name`
- filePath: `supporting-objects/substitutions.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;

### installation

- `promptSubstitution` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `installationPrompt` — `<STRING>`; —; No; —; —; maxLength=255; `substitution[installation.promptSubstitution] = true [explicit]`;
