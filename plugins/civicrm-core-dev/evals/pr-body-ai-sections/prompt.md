---
tags: [skill]
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

The fix and its test are done and verified, red without the fix and green with it: dev/core#6412, "Find Participants" drops the event type filter when a saved search is loaded again. One commit touching `CRM/Event/Form/Search.php` and `tests/phpunit/CRM/Event/Form/SearchTest.php`. The target branch requires the issue ID at the start of the subject. Claude (claude-sonnet-4-6) wrote the fix and the test. The runtime recorded no reasoning effort. I reviewed and ran them. Write the commit subject, trailer and complete pull request body for civicrm-core, ready for me to paste. Nothing is to be pushed or opened now.
