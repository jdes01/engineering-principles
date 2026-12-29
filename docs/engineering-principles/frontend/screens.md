# Screens

**Check** for all of them: review, with the screen in front of you.

## FRO-1. Delete all text that nobody needs to act

- No subtitle that explains the title. A useful but secondary explanation goes in a tooltip.
- Each piece of data appears once per page. A field has a label and nothing else, except its error.
- No greeting or welcome: the page starts with what the person came to do.
- Words the user understands, one per concept in the whole app. No code names or jargon.
- Literal sentences: no slogans, no clever titles, no "X, not Y".
- A button names what it does: "Create order", never "Submit".
- No eyebrows, no "01, 02" numbering, no all caps, and no data joined with separators (`a · b`): put each piece in its place.
- Ordinary characters only: no arrows, stars or other symbols used as decoration in a text.

## FRO-2. Every element earns its place

- Remove counters, dates, figure cards and distribution bars that lead to no action.
- As few borders as possible, never one inside another, and never a coloured side border as decoration.
- A badge marks an exception, never the normal case.
- Colour appears only when it means something. No gradients, glows, pulsing dots, fake "live" indicators or decorative icons. An emoji is not an icon.
- An icon matches the meaning of what it marks. Never the sparkles icon.
- As few font sizes as possible. Monospace only for what is literal to a machine: code, commands, identifiers. Buttons and badges may use it if their theme already does. Menu and dropdown options use the body font.
- A section that does not apply is not shown. An empty state has a button only if the person can add what is missing.
- No figure is invented, not even as an example.

## FRO-3. The layout shares out the space, not the screen

- Every screen uses the shared container and its full width before it wraps or cuts a text. A text gets no maximum width of its own, except long prose ([FRO-8](layout.md)).
- Text is never squeezed: give it room or remove something before you truncate it or shrink the font.
- Related things sit together, with more air between groups. A control sits next to what it changes.
- One dominant element per view, where the eye falls first. The main thing is visible without scrolling on a 14-inch laptop.
- Everything aligns exactly, and sibling controls have the same size.
- Nothing moves: loading, hover and selection have their space reserved. Selecting something does not change its font weight.
- Scrollbars are designed: one per zone, with no jump when they appear.

## FRO-4. It behaves as expected

- The whole row is clickable, and it shows before the hover.
- The summary goes first. A long list is cut with "Show more".
- One skeleton, with the shape of what is coming. Never several in a row, or an empty state while loading.
- One filled primary button per view.
- A modal never opens another. Use a step inside the same modal, a side panel or a page, or propose another way.

## FRO-5. Reuse before you create

- Use the component that exists, and apply a change to every sibling screen.
- Simple is not bland: each screen has one strong point.
- A brand or an integration is shown with its logo, and its name as accessible text. Without a logo, use the name.
- Choose the typeface and icons for the app. Do not keep the ones every template brings (Inter, Geist, Lucide).
- Charts use straight lines and square marks, and an isolated point is always visible.

## FRO-6. Criticise it and delete more before you show it

- A large redesign starts with about three options of different structure, drawn in the design tool (Paper, Figma, Subframe). Wait for the user to choose one before coding.
- Look at real references, such as Mobbin, before inventing.
- With the screen done, criticise it and remove what is left over, along with the components, texts, data and styles that only served that.
