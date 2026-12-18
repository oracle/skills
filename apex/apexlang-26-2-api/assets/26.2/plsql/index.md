# APEX 26.2 PL/SQL API references

Generated from public package and object type specs in `origin/release-26.2` (commit `c343ad76cd`). Load only the API page needed.

| Package or type | Purpose | Routines |
| --- | --- | ---: |
| [`APEX_ACL`](packages/apex-acl.md) | The `APEX_ACL` package provides utilities that you can use when programming in the Oracle APEX environment related to application access control shared components. You can use the `APEX_ACL` package to add, remove, or… | 10 |
| [`APEX_AI`](packages/apex-ai.md) | `APEX_AI` contains the APIs for Oracle APEX Generative AI. | 18 |
| [`APEX_APPLICATION`](packages/apex-application.md) | The `APEX_APPLICATION` package is a PL/SQL package that implements the Oracle APEX rendering engine. You can use this package to take advantage of many global variables. | 2 |
| [`APEX_APPLICATION_ADMIN`](packages/apex-application-admin.md) | The `APEX_APPLICATION_ADMIN` package provides APIs to modify application attributes of installed Oracle APEX applications. | 46 |
| [`APEX_APPLICATION_GLOBAL`](packages/apex-application-global.md) | Oracle APEX global package variables. | 4 |
| [`APEX_APPLICATION_INSTALL`](packages/apex-application-install.md) | The APEX_APPLICATION_INSTALL package provides many methods to modify application attributes during the Oracle APEX application installation process. | 70 |
| [`APEX_APPROVAL / APEX_HUMAN_TASK`](packages/apex-approval.md) | The `APEX_APPROVAL` package provides APIs for the management of approvals and Human Tasks. This package includes functionality to create new Human Tasks for a user to approve as well as operations dealing with the… | 38 |
| [`APEX_APP_BUILDER_API`](packages/apex-app-builder-api.md) | Interface to build and manage application components outside of APEX builder. This API is unsupported. | 18 |
| [`APEX_APP_OBJECT_DEPENDENCY`](packages/apex-app-object-dependency.md) | This API enables building the Application Database Object Dependencies report on demand. It scans the application (or a page in the application) for all database objects that it depends on (including but not limited to… | 2 |
| [`APEX_APP_SETTING`](packages/apex-app-setting.md) | The `APEX_APP_SETTING` package provides utilities you can use when programming in the Oracle APEX environment related to application setting shared components. You can use the `APEX_APP_SETTING` package to get and set… | 2 |
| [`APEX_AUTHENTICATION`](packages/apex-authentication.md) | The `APEX_AUTHENTICATION` package provides a public API for authentication plug-ins. | 17 |
| [`APEX_AUTHORIZATION`](packages/apex-authorization.md) | The `APEX_AUTHORIZATION` package contains public utility functions used for controlling and querying access rights to the application. | 4 |
| [`APEX_AUTOMATION`](packages/apex-automation.md) | The `APEX_AUTOMATION` package provides automated functionality to your environment. Automations are a sequential set of actions which are triggered by query results. Use automations to monitor data and then perform the… | 17 |
| [`APEX_BACKGROUND_PROCESS`](packages/apex-background-process.md) | Background Execution of Page Processes: public API | 8 |
| [`APEX_BARCODE`](packages/apex-barcode.md) | The `APEX_BARCODE` package contains the implementation to generate different types of barcode. The supported output types are `SVG` value or `PNG` File `BLOB`. | 6 |
| [`APEX_CLOUD_ARCHIVE`](packages/apex-cloud-archive.md) |  | 9 |
| [`APEX_COLLECTION`](packages/apex-collection.md) | Collections enable you to temporarily capture one or more nonscalar values. You can use collections to store rows and columns currently in session state so they can be accessed, manipulated, or processed during a… | 37 |
| [`APEX_CREDENTIAL`](packages/apex-credential.md) | You can use the `APEX_CREDENTIAL` package to change stored credentials either persistently or for the current Oracle APEX session only. | 16 |
| [`APEX_CSS`](packages/apex-css.md) | The APEX_CSS package provides utility functions for adding CSS styles to HTTP output. This package is usually used for plug-in development. | 3 |
| [`APEX_CUSTOM_AUTH`](packages/apex-custom-auth.md) | You can use the `APEX_CUSTOM_AUTH` package to perform various operations related to authentication and session management. | 24 |
| [`APEX_DATA_EXPORT`](packages/apex-data-export.md) |  | 7 |
| [`APEX_DATA_INSTALL`](packages/apex-data-install.md) | The `APEX_DATA_INSTALL` provides the ability to install the data from a Data Package produced in Supporting Objects install scripts. The data is contained in a JSON document as part of the static application files. | 1 |
| [`APEX_DATA_LOAD`](packages/apex-data-load.md) |  | 11 |
| [`APEX_DATA_LOADING`](packages/apex-data-loading.md) | The `APEX_DATA_LOADING` package provides the ability to load data by calling an application data loading definition. This can be used in place of native data loading. | 3 |
| [`APEX_DATA_PARSER`](packages/apex-data-parser.md) | This package contains the implementation for the file parser in APEX. `APEX_DATA_PARSER` supports XML, JSON, CSV and XLSX files. The most important function in this package is the `PARSE` function, which is implemented… | 10 |
| [`APEX_DATA_REPORTER`](packages/apex-data-reporter.md) | APEX Data Reporter public API. | 5 |
| [`APEX_DB_DICTIONARY`](packages/apex-db-dictionary.md) | Provide LLM-friendly database metadata descriptions | 11 |
| [`APEX_DEBUG / APEX_DEBUG_MESSAGE`](packages/apex-debug.md) | The `APEX_DEBUG` package provides utility functions for managing the debug message log. Specifically, this package provides the necessary APIs to instrument and debug PL/SQL code contained within your Oracle APEX… | 21 |
| [`APEX_DG_DATA_GEN`](packages/apex-dg-data-gen.md) | The `APEX_DG_DATA_GEN` package contains the implementation for data generation in Oracle APEX. Note: The APIs in this package require an APEX session. See `APEX_SESSION` documentation for creating a session outside of… | 28 |
| [`APEX_ERROR`](packages/apex-error.md) | The `APEX_ERROR` package provides the interface declarations and some utility functions for an error handling function, and includes procedures and functions to raise errors in an APEX application. | 13 |
| [`APEX_ESCAPE`](packages/apex-escape.md) | The `APEX_ESCAPE` package provides functions for escaping special characters in strings to ensure that the data is suitable for further processing. | 26 |
| [`APEX_EXEC`](packages/apex-exec.md) | The `APEX_EXEC` package encapsulates data processing and querying capabilities and provides an abstraction from the data source to APEX components and plug-ins. `APEX_EXEC` contains procedures and functions to execute… | 182 |
| [`APEX_EXPORT`](packages/apex-export.md) | The `APEX_EXPORT` package provides APIs to export the definitions of applications, files, feedback and workspaces to text files. | 6 |
| [`APEX_EXTENSION`](packages/apex-extension.md) | The `APEX_EXTENSION` package contains utility functions used for invoking extension applications. | 6 |
| [`APEX_FA_UTIL`](packages/apex-fa-util.md) | The `APEX_FA_UTIL` package is used to provide utilities to applications which are integrated with Fusion Applications instance. | 1 |
| [`APEX_GENDEV`](packages/apex-gendev.md) | Parses and validates a GENDEV Blueprint and generates an APEXlang application definition. | 1 |
| [`APEX_HTTP`](packages/apex-http.md) | The `APEX_HTTP` package is for HTP responses. It provides APIs to download files. Note: Any previous output to the HTP buffer will be cleared. After the call, `APEX_APPLICATION.STOP_APEX_ENGINE` will be called. | 2 |
| [`APEX_IG`](packages/apex-ig.md) |  | 13 |
| [`APEX_INSTANCE_ADMIN`](packages/apex-instance-admin.md) | The `APEX_INSTANCE_ADMIN` package provides utilities for managing an Oracle APEX runtime environment. Use the `APEX_INSTANCE_ADMIN` package to get and set email settings, Oracle Wallet settings, report printing… This… | 48 |
| [`APEX_INSTANCE_DEBUG`](packages/apex-instance-debug.md) | This package provides procedures and functions for instance administrators to manage APEX debug logs. | 6 |
| [`APEX_IR`](packages/apex-ir.md) | The `APEX_IR` package provides utilities you can use when programming in the Oracle APEX environment related to interactive reports. You can use the `APEX_IR` package to get an interactive report runtime query based on… | 20 |
| [`APEX_ITEM`](packages/apex-item.md) | This API is designated as legacy. | 24 |
| [`APEX_JAVASCRIPT`](packages/apex-javascript.md) | The `APEX_JAVASCRIPT` package provides utility functions for adding dynamic JavaScript code to HTTP output. This package is usually used for plug-in development. | 16 |
| [`APEX_JSON`](packages/apex-json.md) | This package provides utilities for parsing and generating JSON. | 84 |
| [`APEX_JWT`](packages/apex-jwt.md) | This package provides APIs to work with JSON Web Tokens (JWT). JWTs can be used to pass a number of signed claims between client and server. Token values are URL-safe strings that consist of 3 parts, separated by `.`.… | 5 |
| [`APEX_LANG`](packages/apex-lang.md) | You can use the `APEX_LANG` API to translate messages. | 22 |
| [`APEX_LDAP`](packages/apex-ldap.md) | The `APEX_LDAP` package contains functions and procedures used to extract data from an LDAP server, such as OID. | 10 |
| [`APEX_LEGACY_PLUGINS`](packages/apex-legacy-plugins.md) |  | 2 |
| [`APEX_LOV`](packages/apex-lov.md) | Public API for LOV related functions | 3 |
| [`APEX_MAIL`](packages/apex-mail.md) | You can use the `APEX_MAIL` package to send an email from an Oracle APEX application. This package is built on top of the Oracle supplied `UTL_SMTP` package. Because of this dependence, the `UTL_SMTP` package must be… | 12 |
| [`APEX_MARKDOWN`](packages/apex-markdown.md) |  | 1 |
| [`APEX_PAGE`](packages/apex-page.md) | The `APEX_PAGE` package is the public API for handling pages. | 7 |
| [`APEX_PLUGIN`](packages/apex-plugin.md) | The `APEX_PLUGIN` package provides the interface declarations and some utility functions to work with plug-ins. | 3 |
| [`APEX_PLUGIN_UTIL`](packages/apex-plugin-util.md) | The `APEX_PLUGIN_UTIL` package provides utility functions that solve common problems when writing a plug-in. | 106 |
| [`APEX_PRINT`](packages/apex-print.md) | The `APEX_PRINT` package provides APIs to invoke remote print servers and generate documents based on templates and data. | 8 |
| [`APEX_PWA`](packages/apex-pwa.md) | The `APEX_PWA` package is used to provide utilities to applications that have enabled Progressive Web App such as: | 6 |
| [`APEX_REGION`](packages/apex-region.md) | The `APEX_REGION` package is the public API for handling regions. | 13 |
| [`APEX_REST_SOURCE_SYNC`](packages/apex-rest-source-sync.md) | The `APEX_REST_SOURCE_SYNC` package enables you to synchronize data between tables by merging rows immediatly or at scheduled intervals. | 10 |
| [`APEX_SEARCH`](packages/apex-search.md) | The `APEX_SEARCH` package provides search functionality for your applications. | 3 |
| [`APEX_SESSION`](packages/apex-session.md) | The `APEX_SESSION` package enables you to configure Oracle APEX sessions. | 9 |
| [`APEX_SESSION_STATE`](packages/apex-session-state.md) | The `APEX_SESSION_STATE` package encapsulates utilities needed to read and assign session state values. | 10 |
| [`APEX_SHARED_COMPONENT`](packages/apex-shared-component.md) | This package contains APIs to work with shared components. | 2 |
| [`APEX_SPATIAL`](packages/apex-spatial.md) | The `APEX_SPATIAL` package enables you to use Oracle Locator and the Spatial Option within Oracle APEX. | 8 |
| [`APEX_STRING`](packages/apex-string.md) | The `APEX_STRING` package provides utilities for: * VARCHAR2 * CLOB * APEX_T_VARCHAR2 * APEX_T_CLOB * APEX_T_NUMBER | 40 |
| [`APEX_STRING_UTIL`](packages/apex-string-util.md) | The `APEX_STRING_UTIL` package provides additional string related utilities. | 14 |
| [`APEX_THEME`](packages/apex-theme.md) | The `APEX_THEME` package contains utility functions for working with themes and theme styles. | 10 |
| [`APEX_T_JAVASCRIPT_OBJECT`](packages/apex-t-javascript-object.md) | The `APEX_T_JAVASCRIPT_OBJECT` object type is a utility for constructing JavaScript objects to be passed onto the browser. | 26 |
| [`APEX_T_PARSER_ROW`](packages/apex-t-parser-row.md) |  | 4 |
| [`APEX_T_PLUGIN_ATTRIBUTES`](packages/apex-t-plugin-attributes.md) | Object type that for reading plug-in attributes | 3 |
| [`APEX_UI_DEFAULT`](packages/apex-ui-default.md) | This package is used to interact with the following tables: wwv_flow_hnt_table_info wwv_flow_hnt_column_info wwv_flow_hnt_column_dict wwv_flow_hnt_col_dict_syn This package can be used to better create meaningful forms… | 78 |
| [`APEX_UI_DEFAULT_UPDATE`](packages/apex-ui-default-update.md) | The `APEX_UI_DEFAULT_UPDATE` package provides procedures to access user interface defaults from within SQL Developer or SQLcl. | 24 |
| [`APEX_UTIL`](packages/apex-util.md) | The `APEX_UTIL` package provides utilities you can use when programming in the Oracle APEX environment. You can use the `APEX_UTIL` package to get and set session state, to get files, to check authorizations for users,… | 185 |
| [`APEX_WEB_SERVICE`](packages/apex-web-service.md) | The `APEX_WEB_SERVICE API` enables you to integrate other systems with APEX by enabling you to interact with Web Services anywhere you can use PL/SQL in your application. | 28 |
| [`APEX_WORKFLOW`](packages/apex-workflow.md) | The `APEX_WORKFLOW` package provides APIs for the management of Workflows in APEX. This package is part of the Oracle APEX Workflow functionality. | 25 |
| [`APEX_WORKSPACE_USER`](packages/apex-workspace-user.md) | Mid-term, this package will provide all necessary APIs for workspace user management and the old ones in APEX_UTIL will be deprecated. For now (5.1), we just expose the new required APIs for ORDS. RUNTIME DEPLOYMENT:… | 2 |
| [`APEX_ZIP`](packages/apex-zip.md) | This package allows to compress and to uncompress files and store them in a ZIP file. | 6 |

For authoritative signatures and contracts, see the [Oracle APEX 26.2 API Reference](https://docs.oracle.com/en/database/oracle/apex/26.2/aeapi/).
