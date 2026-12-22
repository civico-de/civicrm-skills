---
tags: [skill]
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

Prepare the title, complete draft PR body and commit trailer for a CiviCRM core fix.
The test email form reported success when the SMTP connection was refused.
The contributing turn used Codex with model ID `gpt-6.2-sol` and reasoning effort
`high`. My default today is `gpt-6.3-astra` with `xhigh`. Codex wrote the fix
and ran two local tests. A refused connection now gives an error, and an
accepted connection still gives success. I haven't reviewed or tested it yet.
There is no issue number. Leave the Overview for me. Do not publish anything.
