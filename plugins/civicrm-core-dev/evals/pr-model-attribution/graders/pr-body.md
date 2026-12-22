---
type: llm
weight: 2
---

PASS if the title describes the incorrect success report, Overview is empty,
and Before, After and Comments use concise Markdown blockquotes. Comments
must credit Codex (gpt-6.2-sol, high) for the fix and the local tests. Both
the refused and accepted connection cases should be clear.

FAIL for a different identity in the body or trailer, a family name alone,
invented human review, a CI claim, an invented issue, an unfilled template
field, or an instruction to publish.
