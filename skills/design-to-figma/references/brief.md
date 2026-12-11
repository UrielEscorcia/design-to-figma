# Product brief

The brief is one gate (Gate sequence step 1). This table is the single list of its fields; every mode and route asks from it. Write the answers to `PRODUCT.md`.

| Field | Required | How it is asked |
|---|---|---|
| Users | always | open question in the chat: who they are and their situation |
| Problem | always | open question in the chat: what is wrong or missing for them today. Always asked; research findings never replace it |
| Essential screens | always | from the request when it names them; otherwise an open question in the chat |
| Product name | always | open question in the chat; suggested names may come as options, with one recommended and a free answer allowed |
| UI language and locale | always | options in the form, the locale inferred from the request or the file recommended (dates, currency, number formats) |
| Dark mode | always | options in the form; never assumed |

Send the open questions as one chat message and the defined-option questions in one form, in the same turn (Hard Rule 18). Wait for the answers. When any open question is left unanswered (all of them, or only one, such as the problem), ask the missing ones once more in the chat and wait for the reply before writing `PRODUCT.md`; record "not confirmed" only after that reply leaves them unanswered or the user says to skip them.

Never write an inferred answer in place of asking. An answer the user skipped is recorded as "not confirmed"; a value the file shows is recorded as observed, and one guessed from the screens or research as inferred, never as confirmed.

**Adopted file** ([brownfield.md](brownfield.md)): the file shows the screens, the name and the UI language and locale (recorded as observed). Users and problem are always asked; dark mode is asked when the file has no Dark mode or frames.
