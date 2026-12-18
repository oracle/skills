## Slots

- `change` — Change; buttons; -;
- `edit` — Edit; items, buttons; -;
- `next` — Next; items, buttons; -;
- `previous` — Previous; items, buttons; -;
- `regionBody` — Region Body; items, buttons; -;
- `subRegions` — Sub Regions; -; -;

## Template options

- `t-ContentBlock--padded` — Add Body Padding; Adds padding to the region's body container.;
- `t-ContentBlock--showIcon` — Show Region Icon; Displays the region icon in the region header beside the region title;
- Region Title — Sets the source of the Title Bar region's title.
  - `t-ContentBlock--h1` — Large; -;
  - `t-ContentBlock--h2` — Medium; -;
  - `t-ContentBlock--h3` — Small; -;
- Body Style — Controls the display of the region's body container.
  - `t-ContentBlock--shadowBG` — Shadow Background; Gives the region body a slightly darker background.;
  - `t-ContentBlock--lightBG` — Light Background; Gives the region body a slightly lighter background.;
- Header (`header`) — Determines the display of the Region Header which also contains the Region Title.
  - `t-Region--removeHeader js-removeLandmark` — Hidden; -;
  - `t-ContentBlock--hideHeader js-addHiddenHeadingRoleDesc` — Hidden but accessible; This option will hide the region header. Note that the region title will still be audible for Screen Readers. Buttons placed in the region header will be hidden and inaccessible.;
- Heading Font — Sets the font-family of the heading for this region.
  - `t-ContentBlock--headingFontAlt` — Alternative; -;
