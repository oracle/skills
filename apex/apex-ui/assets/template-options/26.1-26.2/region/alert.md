## Slots

- `close` — Close; buttons; -;
- `create` — Create; buttons; -;
- `next` — Next; items, buttons; -;
- `previous` — Previous; buttons; -;
- `regionBody` — Region Body; items, buttons; -;
- `subRegions` — Sub Regions; -; -;

## Template options

- `t-Alert--colorBG` — Highlight Background; Set alert background color to that of the alert type (warning, success, etc.);
- Alert Display — Sets the layout of the Alert Region.
  - `t-Alert--horizontal` — Horizontal; Show horizontal alert with buttons to the right.;
  - `t-Alert--wizard` — Wizard; Show the alert in a wizard style region.;
- Alert Icons — Sets how icons are handled for the Alert Region.
  - `t-Alert--noIcon` — Hide Icons; Hides alert icons;
  - `t-Alert--defaultIcons` — Show Default Icons; Uses default icons for alert types.;
  - `t-Alert--customIcons` — Show Custom Icons; Set custom icons by modifying the Alert Region's Icon CSS Classes property.;
- Alert Type — Sets the type of alert which can be used to determine the icon, icon color, and the background color.
  - `t-Alert--warning` — Warning; Show a warning alert.;
  - `t-Alert--danger` — Danger; Show an error or danger alert.;
  - `t-Alert--info` — Information; Show informational alert.;
  - `t-Alert--success` — Success; Show success alert.;
- Alert Title — Determines how the title of the alert is displayed.
  - `t-Alert--removeHeading js-removeLandmark` — Hidden; Hides the Alert Title from being displayed.;
  - `t-Alert--accessibleHeading` — Hidden but Accessible; Visually hides the alert title, but assistive technologies can still read it.;
