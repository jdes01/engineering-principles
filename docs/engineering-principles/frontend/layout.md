# Layout

**Check** for all of them: review with a wide and a narrow window, and at 200% and 400% zoom.

## FRO-7. The shell is fixed and the page fills its slot

- The shell gives the navigation, the height and the only `main`. The page gives its header, content, scroll zones and side panel.
- The page itself never scrolls; its zones do.
- The page does not know whether bars or panels are open.
- Navigation has two levels at most. A third is tabs inside the page.

**Why**: if each screen builds its own frame, everything moves when you change screen.

## FRO-8. There are two widths: centred with a maximum, and full

- Centred is the normal one. Full is for what gains with each pixel: a table with many columns, a viewer, a comparison.
- Long continuous prose is the exception and has a reading width.
- Leftover space goes to both sides or to a useful second column.

**Why**: without a maximum, related things drift apart. With a different one per screen, nothing aligns.

## FRO-9. A component adapts to its slot, not to the window

- Use container queries and `repeat(auto-fit, minmax(…))`. Width media queries belong only to the shell.
- At 200% zoom nothing is lost. At 400% (320 px) one column remains, and only a table, a chart or a viewer scrolls sideways, inside its box.

**Why**: opening a panel changes the slot but not the window.

## FRO-10. One header per page: title, actions and tabs

- Actions sit on the title's line. Tabs sit right above what they change.
- A breadcrumb appears only below what the sidebar shows. With a single level above, a link back is enough.

## FRO-11. Settings are a separate place

- They open from the account menu and return to the page the person was on.
- They have their own navigation, grouped by who the change affects: the person or the company.
- One row per setting, in one column. A form does not mix autosave with a save button.

**Why**: they are used rarely, and loose ones take up everyday navigation.

## FRO-12. Each piece fits in the one outside: shell, page, section, component

- Content enters through `children` or a named slot. A prop chooses between designed variants and never describes what goes inside.
- The container sets the outer space with `gap`. A shared component has no outer margin.
- The page asks for the data, or a section that loads on its own. A shared component receives it.

**Why**: a piece that does not know where it is can go anywhere, and asking for data at the top avoids cascading loads.
