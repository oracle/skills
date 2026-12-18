# `apex.pwa`

Source module: `images/libraries/apex/pwa.js`. Generated from documented JSDoc entries at `origin/release-26.2` (c343ad76cd).

The apex.pwa namespace contains Oracle APEX functions related to Progressive Web App features.

## Public namespaced APIs

### `apex.pwa.getDisplayMode()`

Get the current display mode for the PWA.

**Returns** `string`: Current display mode for the PWA

**Example**

```js
const displayMode = apex.pwa.getDisplayMode();
```

### `apex.pwa.getPushSubscription()`

This function returns the current user push subscription object.

**Returns** `Promise`: A Promise that resolves to a PushSubscription object containing details of an existing subscription

**Example**

```js
const subscription = await apex.pwa.getPushSubscription();
```

### `apex.pwa.hasPushSubscription()`

This function is used to verify if the current user is subscribed to push notifications.

**Returns** `Promise`: A Promise that resolves a boolean, based on the if the user is subscribed to push notifications.

**Example**

```js
const hasPushSubscription = await apex.pwa.hasPushSubscription();
```

### `apex.pwa.isInstallable()`

Determines if the current session is eligible for installation of the PWA.

**Returns** `Promise`: A Promise that resolves a boolean, based on installation eligibility

**Example**

```js
const isInstallable = await apex.pwa.isInstallable();
```

### `apex.pwa.openInstallDialog()`

For browsers with automatic PWA installation, this function triggers the installation process.

**Example**

```js
apex.pwa.openInstallDialog();
```

### `apex.pwa.subscribePushNotifications()`

This function is used to subscribe the current user to push notifications.

**Example**

```js
await apex.pwa.subscribePushNotifications();
```

### `apex.pwa.unsubscribePushNotifications()`

This function is used to unsubscribe the current user to push notifications.

**Example**

```js
await apex.pwa.unsubscribePushNotifications();
```


For signatures, parameter details, examples, and runtime behavior, use the [APEX 26.2 JavaScript API reference](https://docs.oracle.com/en/database/oracle/apex/26.2/aexjs/).
