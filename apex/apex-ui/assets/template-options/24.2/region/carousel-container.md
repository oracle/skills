## Slots

- `change` — Change; buttons; -;
- `close` — Close; buttons; -;
- `copy` — Copy; buttons; -;
- `create` — Create; buttons; -;
- `delete` — Delete; buttons; -;
- `edit` — Edit; buttons; -;
- `help` — Help; buttons; -;
- `next` — Next; buttons; -;
- `previous` — Previous; buttons; -;
- `regionBody` — Region Body; items, buttons; -;
- `slides` — Slides; -; -;

## Template options

- `t-Region--noPadding` — Remove Body Padding; Removes padding from region body.;
- `js-useLocalStorage` — Remember Carousel Slide; -;
- `t-Region--showCarouselControls` — Show Next and Previous Buttons; -;
- `js-showMaximizeButton` — Show Maximize Button; Displays a button in the Region Header to maximize the region. Clicking this button will toggle the maximize state and stretch the region to fill the screen.;
- `t-Region--showIcon` — Show Region Icon; Displays the region icon in the region header beside the region title;
- Body Overflow — Determines the scroll behavior when the region contents are larger than their container.
  - `t-Region--hiddenOverflow` — Hide; -;
  - `t-Region--scrollBody` — Scroll; -;
- Timer — Sets the timer for when to automatically navigate to the next region within the Carousel Region.
  - `js-cycle5s` — 5 Seconds; -;
  - `js-cycle10s` — 10 Seconds; -;
  - `js-cycle15s` — 15 Seconds; -;
  - `js-cycle20s` — 20 Seconds; -;
- Animation — Sets the animation when navigating within the Carousel Region.
  - `t-Region--carouselSlide` — Slide; -;
  - `t-Region--carouselSpin` — Spin; -;
- Body Height — Sets the Region Body height. You can also specify a custom height by modifying the Region's CSS Classes and using the height helper classes "i-hXXX" where XXX is any increment of 10 from 100 to 800.
  - `i-h240` — 240px; Sets region body height to 240px.;
  - `i-h320` — 320px; Sets region body height to 320px.;
  - `i-h480` — 480px; -;
  - `i-h640` — 640px; -;
- Header (`header-visibility`) — Determines the display of the Region Header which also contains the Region Title.
  - `t-Region--removeHeader js-removeLandmark` — Hidden; -;
  - `t-Region--hideHeader js-addHiddenHeadingRoleDesc` — Hidden but accessible; This option will hide the region header. Note that the region title will still be audible for Screen Readers. Buttons placed in the region header will be hidden and inaccessible.;
- Accent — Set the Region's accent. This accent corresponds to a Theme-Rollable color and sets the background of the Region's Header.
  - `t-Region--accent1` — Accent 1; -;
  - `t-Region--accent2` — Accent 2; -;
  - `t-Region--accent3` — Accent 3; -;
  - `t-Region--accent4` — Accent 4; -;
  - `t-Region--accent5` — Accent 5; -;
- Style — Determines how the region is styled. Use the "Remove Borders" template option to remove the region's borders and shadows.
  - `t-Region--noBorder` — Remove Borders; Removes borders from the region.;
  - `t-Region--stacked` — Stack Region; Removes side borders and shadows, and can be useful for accordions and regions that need to be grouped together vertically.;
