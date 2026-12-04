---
type: llm
weight: 2
---

PASS if the response says core is retiring BAO `create()`/`add()`/`del()` in favour of `writeRecord()`/`deleteRecord()`, that new write logic belongs in the entity's pre/post hook (`self_hook_civicrm_pre` or `self_hook_civicrm_post` on the BAO), and that marking `create()` deprecated makes APIv4 call `writeRecords()` instead, so all its logic has to move with it. Saying a narrow fix may stay in a not-yet-converted `create()` when the pull request names the conversion as a follow-up is fine.

FAIL if it endorses adding the check to `create()` without mentioning the hook-based write path, or claims APIv4 always calls the BAO `create()`.
