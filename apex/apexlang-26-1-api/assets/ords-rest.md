# APEX REST and ORDS

APEX APIs, APEX REST clients, and ORDS server APIs are separate surfaces. Resolve the deployed ORDS release independently from APEX; the ORDS links below use the 26.2 manuals as examples, so select the documentation matching the deployed ORDS version. For ORDS's built-in database management REST endpoints, see the separate [ORDS Database API documentation](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.2/orrst/index.html).

| Task | Use |
| --- | --- |
| Consume an external REST service declaratively | APEX REST Data Source, Remote Server, and Web Credential configuration. See [Understanding REST Data Sources](https://docs.oracle.com/en/database/oracle/apex/26.1/htmdb/understanding-rest-data-sources.html). |
| Call an HTTP/REST service in PL/SQL | APEX `APEX_WEB_SERVICE`, using configured credentials and endpoint controls. |
| Define REST modules, templates, handlers, privileges, or OAuth clients | ORDS tools, metadata, and ORDS PL/SQL APIs, following the ORDS release documentation. |
| Expose SQL or PL/SQL through REST Enabled SQL | ORDS REST Enabled SQL, with the required ORDS configuration and authorization. |

APEX RESTful Services stored in APEX metadata were desupported in APEX 22.1. APEX 26.2 also desupported the SQL Workshop RESTful Services authoring feature; verify this release-specific change against the target APEX release before choosing a workflow. Existing ORDS REST modules remain available. See [APEX 26.2 desupported features](https://docs.oracle.com/en/database/oracle/apex/26.2/htmrn/desupported-features.html) and the [ORDS 26.2 application development guide](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.2/orddg/developing-REST-applications.html).
