# Internationalization

An app with a single language says so in its `CLAUDE.md`, and then INT-1 and INT-3 do not apply.

## INT-1. There are three languages, and they do not mix

| Language | Who sets it | Example |
|---|---|---|
| Interface | each person | menus, errors, dates and figures |
| Content | the document or project | names, notes, chapters |
| Source | the original document | a literal quote |

A quote is never translated. If needed, a translation goes next to it, marked as one.

## INT-2. The backend returns codes and data

No sentences, no formatted figures and no country names. This covers errors, notices and automatic titles.

## INT-3. Texts live in one typed catalogue per language

All have the same type, so a missing text does not compile. A text with data is one whole message with variables, never glued pieces: word order, gender and plurals change with the language.

A shared component receives its content and only looks up the texts it generates itself, such as an accessibility label.

**Check**: types, and a lint rule against fixed locales and literal texts.

## INT-4. Numbers, dates, currencies and plurals use `Intl`

The locale comes from the person, never from a constant.

## INT-5. A headline says what is measured, and gives no opinion

"Cost per customer in the first year", with the figure next to it. Choosing what to compare it with is already interpreting.

## INT-7. The values of a country are data, not code

Taxes, thresholds, currency and their source are stored with a date and can be edited. If one is missing, ask for it instead of assuming it.

## INT-8. Reading a document depends on its language

"1.234" is one thousand two hundred and thirty-four in Spanish and one point two three four in English. Store the document's language and parse with its rules. If the app cannot read that language, it says so.

## INT-9. The screen assumes no direction or text length

Use logical properties (`margin-inline-start`, not `margin-left`). No text depends on a fixed width: German takes far more room than English.
