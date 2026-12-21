# templateOption

- componentType: `templateOption`
- identifierRequired: true
- identifierProperty: `staticId`

## Properties

### identification (direct group)

- `name` — `<STRING>`; —; Yes; —; —; maxLength=30; —;
- `group` — `<@templateOptionGroup>`; —; No; —; —; lovType=COMPONENT; —;
- `sequence` — `<INTEGER>`; —; Yes; —; —; —; —;

### appearance

- `cssClasses` — `<STRING>`; —; Yes; —; —; acceptsArray, maxLength=255; —;

### help

- `helpText` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;

### advanced

- `isAdvancedOption` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `staticId` — `<STRING>`; —; Yes; —; —; declarationIdentifier, maxLength=255; —;
- `identifier` — `<STRING>`; —; No; —; —; maxLength=255; —;

### subscription

- `master` — `<@templateOption>`; —; No; —; —; lovType=COMPONENT; `?`;
- `master` — `<@templateOption>`; —; No; —; `<enum:[@/8842.261/universal-theme/blank/contain-body-content, @/8842.261/universal-theme/drawer/drawer-size-extra-large, @/8842.261/universal-theme/drawer/drawer-size-large, @/8842.261/universal-theme/drawer/drawer-size-medium, @/8842.261/universal-theme/drawer/drawer-size-small, @/8842.261/universal-theme/drawer/position-bottom, @/8842.261/universal-theme/drawer/position-end, @/8842.261/universal-theme/drawer/position-start, @/8842.261/universal-theme/drawer/position-top, @/8842.261/universal-theme/drawer/remove-body-padding, @/8842.261/universal-theme/left-and-right-side-columns/sticky-header-on-mobile, @/8842.261/universal-theme/left-side-column/sticky-header-on-mobile, @/8842.261/universal-theme/login/page-background-1, @/8842.261/universal-theme/login/page-background-2, @/8842.261/universal-theme/login/page-background-3, @/8842.261/universal-theme/login/page-layout-split, @/8842.261/universal-theme/marquee/sticky-header-on-mobile, @/8842.261/universal-theme/minimal-no-navigation/sticky-header-on-mobile, @/8842.261/universal-theme/modal-dialog/remove-body-padding, @/8842.261/universal-theme/modal-dialog/stretch-to-fit-window, @/8842.261/universal-theme/right-side-column/sticky-header-on-mobile, @/8842.261/universal-theme/standard/sticky-header-on-mobile, @/8842.261/universal-theme/wizard-modal-dialog/remove-body-padding, @/8842.261/universal-theme/wizard-modal-dialog/stretch-to-fit-window]>`; —; `?`;
