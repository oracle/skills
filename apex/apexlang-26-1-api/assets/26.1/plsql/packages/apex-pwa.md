# APEX_PWA

Source: `core/wwv_flow_pwa_api.sql` at `origin/release-26.1` (c7510cf46e); public package spec `WWV_FLOW_PWA_API`.

The `APEX_PWA` package is used to provide utilities to applications that have enabled Progressive Web App such as:

Full package contracts: [APEX_PWA](https://docs.oracle.com/en/database/oracle/apex/26.1/aeapi/APEX_PWA.html).

This page indexes public routines. Use the Oracle reference for constants, types, exceptions, and complete examples.

### `generate_push_credentials (procedure)`

```plsql
procedure generate_push_credentials (
    p_application_id in number default wwv_flow_security.g_flow_id );
```

This procedure regenerates push credential keys based on the provided application ID.

**Parameters**

- `p_application_id`: ID of the application. Defaults to current application.

### `has_push_subscription (function)`

```plsql
function has_push_subscription(
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2 default wwv_flow_security.g_user )
    return boolean;
```

Copyright (c) 2022, 2025, Oracle and/or its affiliates. Filename: wwv_flow_pwa_api.sql The `APEX_PWA` package is used to provide utilities to applications that have enabled Progressive Web App such as: Subscribing and unsubscribing users for push…

**Parameters**

- `p_application_id`: ID of the application that has the push subscription.
- `p_user_name`: Username of the user that has the push subscription.

**Returns:** Function returns boolean containing whether a user is subscribed to an application.

### `push_queue (procedure)`

```plsql
procedure push_queue;
```

This procedure triggers the database job to send all push notifications in the queue.

### `send_push_notification (procedure)`

```plsql
procedure send_push_notification(
    p_application_id in number   default wwv_flow_security.g_flow_id,
    p_user_name      in varchar2,
    p_title          in varchar2,
    p_body           in varchar2 default null,
    p_icon_url       in varchar2 default null,
    p_target_url     in varchar2 default null );
```

This procedure sends a push notifications to a user. All devices that the user subscribed to will receive the push notification.

**Parameters**

- `p_application_id`: ID of the application that contains the user to send the push notification to. Defaults to current application.
- `p_user_name`: Username of the user that should receive the push notification.
- `p_title`: Title of the push notification.
- `p_body`: Body of the push notification.
- `p_icon_url`: URL of the icon that should be displayed on the push notification. Defaults to the provided application icon.
- `p_target_url`: URL of the page that will be opened when the user clicks on the push notification. This works better when deep linking is enabled or rejoin session is enabled on the application. Defaults to the home page of the…

### `subscribe_push_notifications (procedure)`

```plsql
procedure subscribe_push_notifications(
    p_application_id         in number   default wwv_flow_security.g_flow_id,
    p_user_name              in varchar2 default wwv_flow_security.g_user,
    p_subscription_interface in varchar2 );
```

This procedure subscribes a user to receive push notifications from an application.

**Parameters**

- `p_application_id`: ID of the application that has the push subscription.
- `p_user_name`: Username of the user that has the push subscription.
- `p_subscription_interface`: Subscription object (`JSON`) generated from a browser.

### `unsubscribe_push_notifications (procedure)`

```plsql
procedure unsubscribe_push_notifications(
    p_application_id         in number   default wwv_flow_security.g_flow_id,
    p_user_name              in varchar2 default wwv_flow_security.g_user,
    p_subscription_interface in varchar2 default null );
```

This procedure unsubscribes a user so that they no longer receive push notifications from an application.

**Parameters**

- `p_application_id`: ID of the application that has the push subscription.
- `p_user_name`: Username of the user that has the push subscription.
- `p_subscription_interface`: Subscription object (`JSON`) generated from a browser. If provided, it will only unsubscribe this subscription. If not provided, it will unsubscribe all subscriptions.
