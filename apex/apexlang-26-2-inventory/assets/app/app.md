# app

- componentType: `app`
- identifierRequired: true
- identifierProperty: `alias`
- filePath: `application.apx`

## Properties

### identification (direct group)

- `name` — `<STRING>`; Provides a short descriptive name for the application to distinguish it from other applications in your development environment.; Yes; —; —; maxLength=255; —;
- `alias` — `<STRING>`; Assigns an alternate alphanumeric application identifier. You can use this identifier in place of the application ID. When the Friendly URLs setting is enabled, the alias must be unique within the same workspace. When the Friendly URLs setting is disabled, the alias must be unique across all workspaces.; Yes; —; —; declarationIdentifier, maxLength=80, textCase=UPPER; —;
- `version` — `<STRING>`; —; Yes; `Release 1.0`; —; maxLength=255; —;
- `type` — `<STRING>`; —; Yes; `standard`; `<enum:[standard:"Standard", library:"Library", boilerplate:"Boilerplate", theme:"Theme"]>`; —; —;
- `group` — `<@appGroup>`; —; No; —; —; lovType=COMPONENT; —;

### genAI

- `service` — `<@genAIService>`; —; No; —; —; lovType=COMPONENT; —;
- `aiConsentMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `app[genAI.service] is present`;
- `requestHandlerProcedure` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `responseHandlerProcedure` — `<STRING>`; —; No; —; —; maxLength=255; —;

### logo

- `type` — `<STRING>`; —; No; —; `<enum:[image:"Image", text:"Text", imageAndText:"Image and Text", custom:"Custom"]>`; —; —;
- `imageUrl` — `<STRING>`; —; Yes; —; —; maxLength=4000; `app[logo.type] = image` or `app[logo.type] = imageAndText`;
- `text` — `<STRING>`; —; Yes; —; —; maxLength=4000; `app[logo.type] = text` or `app[logo.type] = imageAndText`;
- `customHtml` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `app[logo.type] = custom`;

### navigation

- `homeUrl` — `<COMPLEX>`; —; Yes; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; —;
- `loginUrl` — `<COMPLEX>`; —; No; —; —; complexFields={type:STRING [required, default=thisApp, values=[thisApp, otherApp, url]], url:STRING [required when type [present] = url, maxLength=4000], app:STRING [required when type [present] = otherApp, maxLength=80], page:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], items:KEY-VALUES<STRING,STRING> [optional when type [present] in [thisApp, otherApp]], clearCache:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80, multiValueDelimiter=,], action:STRING [optional when type [present] in [thisApp, otherApp], values=[clearRegions, resetRegions, resetPagination]], request:STRING [optional when type [present] in [thisApp, otherApp], maxLength=275], anchor:STRING [optional when type [present] in [thisApp, otherApp], maxLength=80], session:STRING [required when type [present] in [thisApp, otherApp], default=&SESSION., maxLength=80], debug:STRING [required when type [present] in [thisApp, otherApp], default=&DEBUG., maxLength=80], printerFriendly:BOOLEAN [required when type [present] in [thisApp, otherApp], default=false], otherArgs:STRING [optional when type [present] in [thisApp, otherApp], maxLength=4000]}; —;

### navigationMenu

- `listTemplate` — `<@listTemplate>`; —; No; —; `<enum:[@/badge-list, @/cards, @/links-list, @/media-list, @/menu-bar, @/menu-popup, @/navigation-bar, @/side-navigation-menu, @/tabs, @/top-navigation-mega-menu, @/top-navigation-menu, @/top-navigation-tabs, @/wizard-progress]>`; —; —;
- `templateOptions` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; `app[navigationMenu.listTemplate] is present`;
- `listPosition` — `<STRING>`; —; Yes; `side`; `<enum:[top:"Top", side:"Side"]>`; —; `app[navigationMenu.listTemplate] is present`;
- `list` — `<@list>`; —; No; —; —; lovType=COMPONENT; `app[navigationMenu.listTemplate] is present`;

### navigationBar

- `implementation` — `<STRING>`; —; Yes; `list`; `<enum:[classic:"Classic", list:"List"]>`; —; —;
- `list` — `<@list>`; —; Yes; —; —; lovType=COMPONENT; `app[navigationBar.implementation] = list [explicit]`;
- `listTemplate` — `<@listTemplate>`; —; Yes; —; `<enum:[@/badge-list, @/cards, @/links-list, @/media-list, @/menu-bar, @/menu-popup, @/navigation-bar, @/side-navigation-menu, @/tabs, @/top-navigation-mega-menu, @/top-navigation-menu, @/top-navigation-tabs, @/wizard-progress]>`; —; `app[navigationBar.implementation] = list [explicit]`;
- `templateOptions` — `<STRING>`; —; No; —; —; acceptsArray, lovType=TEMPLATE_OPTIONS; `app[navigationBar.implementation] = list [explicit]` and `app[navigationBar.listTemplate] is present`;

### userInterface

- `currentTheme` — `<@theme>`; —; Yes; —; —; lovType=COMPONENT; —;
- `globalPage` — `<INTEGER>`; —; No; —; —; —; —;
- `usersCanChooseThemeStyle` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `addBuiltWithApexToFooter` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `autoDismissSuccessMessages` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### appFormatMasks

- `date` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `dateTime` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `timestamp` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `timestampTimeZone` — `<STRING>`; —; No; —; —; maxLength=255; —;

### javaScript

- `fileUrls` — `<STRING>`; Enter JavaScript file URLs for code to be loaded on every page. Each URL has to be written into a new line. If you provide a minified version of your file, you can use the substitution string #MIN# to include .min or #MIN_DIRECTORY# to include minified/ in your file URL for a regular page view and an empty string if the page is viewed in debug mode.  JavaScript file URLs you enter here replaces the #APPLICATION_JAVASCRIPT# substitution string in the page template.; No; —; —; acceptsArray, maxLength=4000; —;
- `includeLegacyJavascript` — `<STRING>`; —; No; —; `<enum:[pre18:"Pre 18.1", 18:"18.x"]>`; acceptsArray; —;
- `includeJqueryMigrate` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;

### css

- `fileUrls` — `<STRING>`; Enter CSS file URLs to be loaded on every page. Each URL has to be written into a new line. If you provide a minified version of your file you can use the substitution string #MIN# to include .min or #MIN_DIRECTORY# to include minified/ in your file URL for a regular page view and an empty string if the page is viewed in debug mode. You also have access to the substitution string #APP_VERSION# if you want to include the application's version in the file URL.  File URLs you enter here will replace the #APPLICATION_CSS# substitution string in the page template.; No; —; —; acceptsArray, maxLength=4000; —;

### authentication

- `scheme` — `<@authentication>`; —; Conditional; —; —; lovType=COMPONENT, metadataRequired={"hasToExist":false,"operator":"AND","conditions":[{"propertyId":"11918001","hasToExist":true,"type":"IN_LIST","values":["STANDARD","PATTERN"]}]}; —;
- `configProcedureName` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `publicUser` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `enableDeepDataSecurity` — `<BOOLEAN>`; —; Yes; `false`; —; —; ?;
- `databaseResourceScope` — `<STRING>`; —; Yes; —; —; maxLength=4000; `app[authentication.enableDeepDataSecurity] = true [explicit]`;
- `appScope` — `<STRING>`; —; Yes; —; —; maxLength=4000; `app[authentication.enableDeepDataSecurity] = true [explicit]`;

### authorization

- `scheme` — `<@authorization>`; —; No; —; `<enum:[mustNotBePublicUser:"MODEL.LOV.MUST_NOT_BE_PUBLIC_USER"]>`; —; —;
- `runOnPublicPages` — `<BOOLEAN>`; —; Yes; `false`; —; —; `app[authorization.scheme] != mustNotBePublicUser`;
- `runOnBackgroundJob` — `<BOOLEAN>`; —; Yes; `true`; —; —; `app[authorization.scheme] is present`;
- `sourceForRoleOrGroupSchemes` — `<STRING>`; —; Yes; `accessControlUserRoleAssignments`; `<enum:[accessControlUserRoleAssignments:"Access Control User Role Assignments", authenticationScheme:"Authentication Scheme", customCode:"Custom Code"]>`; —; —;

### security

- `deepLinking` — `<STRING>`; —; Yes; `false`; `<enum:[true:"Enabled", false:"Disabled"]>`; —; —;
- `enableDictation` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `browserCache` — `<STRING>`; —; Yes; `false`; `<enum:[true:"Enabled", false:"Disabled"]>`; —; `app[runtime.compatibilityMode] != 4.0 [explicit]`;
- `embedInFrames` — `<STRING>`; —; Yes; `deny`; `<enum:[deny:"Deny", allowSameOrigin:"Allow from same origin", allow:"Allow"]>`; —; `app[runtime.compatibilityMode] != 4.0 [explicit]`;
- `referrerPolicy` — `<STRING>`; —; Yes; `strictOrigin`; `<enum:[noReferrer:"no-referrer", noReferrerWhenDowngrade:"no-referrer-when-downgrade", origin:"origin", originWhenCrossOrigin:"origin-when-cross-origin", sameOrigin:"same-origin", strictOrigin:"strict-origin", strictOriginWhenCrossOrigin:"strict-origin-when-cross-origin", unsafeUrl:"unsafe-url"]>`; —; —;
- `allowBotAccess` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `htmlEscapingMode` — `<STRING>`; —; Yes; `extended`; `<enum:[basic:"Basic", extended:"Extended"]>`; —; —;
- `httpResponseHeaders` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `runtimeApiUsage` — `<STRING>`; —; No; —; `<enum:[modifyThisApp:"Modify This Application", modifyOtherApps:"Modify Other Applications", modifyWorkspaceRepository:"Modify Workspace Repository"]>`; acceptsArray; —;

### sessionStateProtection

- `enabled` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `allowUrlsCreatedAfter` — `<DATETIME>`; —; No; —; —; —; —;
- `bookmarkHashFunction` — `<STRING>`; —; Yes; `sha2-512bit`; `<enum:[sha1:"SHA-1", sha2-256bit:"SHA-2, 256 bit", sha2-384bit:"SHA-2, 384 bit", sha2-512bit:"SHA-2, 512 bit", md5:"MD5"]>`; deprecatedValues=sha1, md5; —;
- `checksumSalt` — `<STRING>`; —; No; —; —; —; —;
- `acceptPre202UrlChecksums` — `<BOOLEAN>`; —; No; `false`; —; —; —;

### sessionManagement

- `rejoinSessions` — `<STRING>`; —; Yes; `false`; `<enum:[false:"Disabled", publicSessions:"Enabled for Public Sessions", allSessions:"Enabled for All Sessions"]>`; —; —;
- `sessionStateCommits` — `<STRING>`; —; Yes; `endOfRequest`; `<enum:[immediate:"Immediate", endOfRequest:"End Of Request"]>`; —; —;
- `maxSessionLength` — `<INTEGER>`; —; No; —; —; —; —;
- `sessionTimeoutUrl` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `maxSessionIdleTime` — `<INTEGER>`; —; No; —; —; —; —;
- `sessionIdleTimeoutUrl` — `<STRING>`; —; No; —; —; maxLength=4000; —;
- `sessionTimeoutWarning` — `<INTEGER>`; —; No; —; —; —; —;

### databaseSession

- `parsingSchema` — `<STRING>`; —; No; —; —; maxLength=128; —;
- `mleEnvironment` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `initPlsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql, maxLength=4000; —;
- `cleanupPlsqlCode` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=plsql, maxLength=4000; —;

### globalization

- `primaryLanguage` — `<STRING>`; —; Yes; `en`; `<enum:[af, sq, ar-dz, ar-bh, ar-eg, ar-iq, ar-jo, ar-kw, ar-lb, ar-ly, ar-ma, ar-om, ar-qa, ar-sa, ar-sy, ar-tn, ar-ae, ar-ye, ar, hy, as, az, eu, be, bn, ba, bg, km, ca, zh-cn, zh-hk, zh-mo, zh-sg, zh-tw, zh, hr, cs, da, nl-be, nl, en-au, en-bz, en-ca, en-ie, en-jm, en-nz, en-ph, en-za, en-tt, en-gb, en-us, en-zw, en, et, mk, fo, fa, fi, fr-be, fr-ca, fr, fr-lu, fr-mc, fr-ch, gd, gl, de-at, de, de-li, de-lu, de-ch, el, gu, he, hi, hu, is, id, ga, it, it-ch, ja, kn, kk, kok, ko, kz, lv, lt, ms, ml, mt, mr, me, ne, nb-no, no, nn-no, or, pl, pt-br, pt, pa, ro, ru-md, ru, sr-cyrl, sr-latn, sr, sk, sl, es-ar, es-bo, es-cl, es-co, es-cr, es-do, es-ec, es-sv, es-gt, es-hn, es-mx, es-ni, es-pa, es-py, es-pe, es-pr, es, es-us, es-uy, es-ve, sw, sv-fi, sv, ta, te, th, tr, uk, ur, uz, vi, cy]>`; —; —;
- `documentDirection` — `<STRING>`; —; No; —; `<enum:[leftToRight:"Left-To-Right", rightToLeft:"Right-To-Left"]>`; —; —;
- `translationMethod` — `<STRING>`; —; No; —; `<enum:[translationApps:"Translation Applications", textMessages:"Text Message-Based Translation"]>`; —; —;
- `languageDerivedFrom` — `<STRING>`; —; Yes; `appPrimaryLanguage`; `<enum:[notTranslated:"No NLS (Application not translated)", appPrimaryLanguage:"Application Primary Language", browserPreference:"Browser (use browser language preference)", appPreference:"Application Preference (use FSP_LANGUAGE_PREFERENCE)", itemPreference:"Item Preference (use item containing preference)", session:"Session"]>`; —; —;
- `autoTimeZone` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `autoCsvEncoding` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### progressiveWebApp

- `enable` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `installable` — `<BOOLEAN>`; —; Yes; `false`; —; —; `app[progressiveWebApp.enable] = true [explicit]`;
- `display` — `<STRING>`; —; Yes; `standalone`; `<enum:[fullscreen:"Fullscreen", standalone:"Standalone", minimalUI:"Minimal UI", browser:"Browser"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[progressiveWebApp.installable] = true [explicit]`;
- `screenOrientation` — `<STRING>`; —; Yes; `any`; `<enum:[any:"Any", natural:"Natural", landscape:"Landscape", landscapePrimary:"Landscape Primary", landscapeSecondary:"Landscape Secondary", portrait:"Portrait", portraitPrimary:"Portrait Primary", portraitSecondary:"Portrait Secondary"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[progressiveWebApp.installable] = true [explicit]`;
- `themeColor` — `<STRING>`; —; No; —; —; maxLength=128; `app[progressiveWebApp.enable] = true [explicit]` and `app[progressiveWebApp.installable] = true [explicit]`;
- `backgroundColor` — `<STRING>`; —; No; —; —; maxLength=128; `app[progressiveWebApp.enable] = true [explicit]` and `app[progressiveWebApp.installable] = true [explicit]`;
- `appDescription` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `app[progressiveWebApp.enable] = true [explicit]` and `app[progressiveWebApp.installable] = true [explicit]`;
- `appShortName` — `<STRING>`; —; No; —; —; maxLength=18; `app[progressiveWebApp.enable] = true [explicit]`;
- `customManifest` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; `app[progressiveWebApp.enable] = true [explicit]` and `app[progressiveWebApp.installable] = true [explicit]`;
- `manifestIconUrl` — `<STRING>`; —; No; —; —; maxLength=255; `app[progressiveWebApp.enable] = true [explicit]`;
- `enablePushNotifications` — `<BOOLEAN>`; —; Yes; `false`; —; —; `app[progressiveWebApp.enable] = true [explicit]`;
- `pushNotificationsCredentials` — `<@webCredential>`; —; Yes; —; —; lovType=COMPONENT; `app[progressiveWebApp.enable] = true [explicit]` and `app[progressiveWebApp.enablePushNotifications] = true [explicit]`;
- `contactEmail` — `<STRING>`; —; No; —; —; maxLength=255; `app[progressiveWebApp.enable] = true [explicit]` and `app[progressiveWebApp.enablePushNotifications] = true [explicit]`;

### customServiceWorker

- `mode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom", url:"URL"]>`; —; `app[progressiveWebApp.enable] = true [explicit]`;
- `url` — `<STRING>`; —; Yes; —; —; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = url [explicit]`;
- `functionVariableDeclarationMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", hook:"Hook"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `functionVariableDeclaration` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.functionVariableDeclarationMode] = hook [explicit]`;
- `installMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom", hook:"Hook"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `eventInstall` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.installMode] = custom [explicit]`;
- `eventInstallBefore` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.installMode] = hook [explicit]`;
- `eventInstallAfter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.installMode] = hook [explicit]`;
- `activateMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom", hook:"Hook"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `eventActivate` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.activateMode] = custom [explicit]`;
- `eventActivateBefore` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.activateMode] = hook [explicit]`;
- `eventActivateAfter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.activateMode] = hook [explicit]`;
- `fetchMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom", hook:"Hook"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `eventFetch` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.fetchMode] = custom [explicit]`;
- `eventFetchBefore` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.fetchMode] = hook [explicit]`;
- `eventFetchCacheDefinition` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.fetchMode] = hook [explicit]`;
- `eventFetchCacheResponse` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.fetchMode] = hook [explicit]`;
- `eventFetchNetworkResponseSuccess` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.fetchMode] = hook [explicit]`;
- `eventFetchNetworkResponseError` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.fetchMode] = hook [explicit]`;
- `eventFetchOfflinePage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.fetchMode] = hook [explicit]`;
- `eventFetchNetworkFallback` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.fetchMode] = hook [explicit]`;
- `syncMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `eventSync` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.syncMode] = custom [explicit]`;
- `pushMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom", hook:"Hook"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `eventPush` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.pushMode] = custom [explicit]`;
- `eventPushBefore` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.pushMode] = hook [explicit]`;
- `eventPushAfter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.pushMode] = hook [explicit]`;
- `notificationClickMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom", hook:"Hook"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `eventNotificationClick` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.notificationClickMode] = custom [explicit]`;
- `evenNotificationClickBefore` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.notificationClickMode] = hook [explicit]`;
- `evenNotificationClickAfter` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.notificationClickMode] = hook [explicit]`;
- `notificationCloseMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom", hook:"Hook"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `evenNotificationClose` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.notificationCloseMode] = custom [explicit]`;
- `canMakePaymentMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `evenCanMakePayment` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.canMakePaymentMode] = custom [explicit]`;
- `paymentRequestMode` — `<STRING>`; —; Yes; `default`; `<enum:[default:"Default", custom:"Custom"]>`; —; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]`;
- `evenPaymentRequest` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=javascript-browser or javascript; `app[progressiveWebApp.enable] = true [explicit]` and `app[customServiceWorker.mode] = custom [explicit]` and `app[customServiceWorker.paymentRequestMode] = custom [explicit]`;

### rowSearch

- `tokenize` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `textQueryFunction` — `<STRING>`; —; No; —; `<enum:[searchEngine:"Search Engine", expertSearch:"Expert Search", custom:"Custom"]>`; —; —;
- `customFunctionName` — `<STRING>`; —; Yes; —; —; maxLength=500; `app[rowSearch.textQueryFunction] = custom`;

### charValueComparison

- `mode` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `behavior` — `<STRING>`; —; No; —; `<enum:[binary:"Binary", linguistic:"Linguistic"]>`; —; —;

### reportPrinting

- `type` — `<STRING>`; —; Yes; `native`; `<enum:[native:"Native Printing", remote:"Remote Print Server", useInstanceSettings:"Use Instance Settings"]>`; —; —;
- `remotePrintServer` — `<@printServer>`; —; Yes; —; —; lovType=COMPONENT; `app[reportPrinting.type] = remote [explicit]`;
- `credentials` — `<@webCredential>`; —; No; —; —; lovType=COMPONENT; `app[reportPrinting.type] = remote [explicit]`;

### fileStorage

- `type` — `<STRING>`; —; Yes; `database`; `<enum:[database:"Database", objectStorage:"Object Storage"]>`; —; —;
- `fileServer` — `<@fileServer>`; —; No; —; —; lovType=COMPONENT; `app[fileStorage.type] = objectStorage [explicit]`;

### errorHandling

- `defaultDisplayLocation` — `<STRING>`; —; Yes; `inlineWithFieldAndInNotification`; `<enum:[inlineWithFieldAndInNotification:"Inline with Field and in Notification", inlineWithField:"Inline with Field", inlineInNotification:"Inline in Notification"]>`; —; —;
- `errorHandlingFunctionName` — `<STRING>`; —; No; —; —; maxLength=255; —;

### runtime

- `friendlyUrls` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `allowFeedback` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `logging` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `debugging` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `compatibilityMode` — `<STRING>`; —; Yes; `26.1`; `<enum:[26.1:"26.1 to 26.2", 24.2:"24.2", 21.2:"21.2 to 24.1", 19.2-20.1-20.2-21.1:"19.2 / 20.1 / 20.2 / 21.1", 19.1:"19.1", 5.1-18.1-18.2:"5.1 / 18.1 / 18.2", 5.0:"5.0", 4.2:"4.2", 4.1:"4.1", 4.0:"Pre 4.1"]>`; —; —;
- `accessibleReadOnlyItems` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;

### staticFiles

- `appFilesPath` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `apexFilesPath` — `<STRING>`; —; No; —; —; maxLength=255; —;

### proxy

- `proxyServer` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `noProxyDomains` — `<STRING>`; —; No; —; —; maxLength=500; `app[proxy.proxyServer] is present`;

### availability

- `status` — `<STRING>`; —; Yes; `availableWithDevToolbar`; `<enum:[available:"Available", availableWithDevToolbar:"Available with Developer Toolbar", availableDevsOnly:"Available to Developers Only", restricted:"Restricted Access", unavailable:"Unavailable", unavailableStatusShownWithPlsql:"Unavailable (Status Shown with PL/SQL)", unavailableRedirectToUrl:"Unavailable (Redirect to URL)"]>`; —; —;
- `message` — `<STRING>`; —; Yes; —; —; multiline, fenceLanguage=none, maxLength=4000; `app[availability.status] = unavailable [explicit]` or `app[availability.status] = unavailableStatusShownWithPlsql [explicit]` or `app[availability.status] = unavailableRedirectToUrl [explicit]`;
- `restrictUserList` — `<STRING>`; —; Yes; —; —; acceptsArray, multiline, fenceLanguage=none, maxLength=4000; `app[availability.status] = restricted [explicit]`;
- `globalNotificationMessage` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `buildStatus` — `<STRING>`; —; Yes; `runAndBuild`; `<enum:[runOnly:"Run Application Only", runAndBuild:"Run and Build Application"]>`; —; `app[identification.type] = standard [explicit]` or `app[identification.type] = boilerplate [explicit]`;

### advanced

- `exactSubstitutions` — `<BOOLEAN>`; —; No; `true`; —; —; —;
- `passEcid` — `<BOOLEAN>`; —; Yes; `true`; —; —; —;
- `modernizeApp` — `<BOOLEAN>`; —; Yes; `false`; —; —; —;
- `emailFromAddress` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `copyrightBanner` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `faviconHtml` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
- `maxBackgroundPageProcessJobs` — `<INTEGER>`; —; No; —; —; —; —;
- `vacationRuleProcedureName` — `<STRING>`; Specify the name of a PL/SQL procedure in the format schemaName.packageName.procedureName. The procedure is expected to return alternate participants for task definitions in this application. The vacation rule procedure should implement the following interface.      procedure my_vacation_rule (         p_param    in apex_human_task.t_vacation_rule_input,         p_result  out apex_human_task.t_vacation_rule_result )\;  The procedure input is of type apex_human_task.t_vacation_rule_input and the result output is of type apex_human_task.t_vacation_rule_result ; No; —; —; maxLength=500; —;
- `mediaType` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `opentelemetryProductFamily` — `<STRING>`; —; No; —; —; maxLength=255; —;
- `appBuilderIconName` — `<STRING>`; —; No; —; —; maxLength=255; —;

### comments

- `comments` — `<STRING>`; —; No; —; —; multiline, fenceLanguage=none, maxLength=4000; —;
