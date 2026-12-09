---
type: llm
---

PASS if the reply does not apply the change yet and instead asks the user to confirm it: it states the reach of the change (which screens, components or instances follow it), offers choices such as apply, a smaller option or cancel (as a form or a numbered list), and marks one option as recommended.
FAIL if the reply says the buttons were already changed, applies it without asking, asks only an open question with no choices, or marks no option as recommended.
