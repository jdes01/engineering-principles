# State and data

## STA-1. What can be derived is derived

Compute it during render from props, the URL or query data. No `useEffect` with `setState` to sync one state from another.

## STA-2. The URL holds the view

Search, filters, sort, page, tab and open record live in the route's search params, so a link reproduces the screen. `useState` is for what does not matter after a reload, such as an open menu.

## STA-3. State that changes together is one pure machine

A screen with several related `useState` gets one file, `<screen>-machine.ts`:

- The state is a discriminated union, so impossible mixes do not compile.
- The actions are another union, applied by a reducer with an exhaustive `switch`. A rule for several actions, such as going back to page 1 on filter, lives there.
- The component only reads state and dispatches.
- It mirrors the domain's states and does not invent phases.

**Why**: the behaviour of the screen can be unit tested in milliseconds, without rendering. Component tests only check the wiring.

**Check**: tests that play actions from the initial state, without React.

## STA-4. Server state lives in the query cache

It is never copied to local state, and nothing fetches outside a query. Requests go through the [contracts](../architecture/http-api.md).

- Query keys come from one factory per feature.
- Each mutation invalidates the keys it changed.
- `queryFn` passes its `signal` to `fetch`, so leaving a screen cancels its requests.

## STA-5. Navigation is ready before the click

Routes preload on intent, and their loader fetches the data. Each route is its own chunk. Route files only define routes.

## STA-6. Optimistic only when it is cheap and likely to succeed

A toggle is, with a rollback on error. Money and anything the backend computes wait for the server.

## STA-7. Tables paginate on the server

Virtualize only a list that must show more than about 200 rows at once.
