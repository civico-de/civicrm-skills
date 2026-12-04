---
tags: [skill]
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

I am fixing a civicrm-core bug: saving a Pledge through APIv4 overwrites a field it should keep. My plan is to add a check to `CRM_Pledge_BAO_Pledge::create()` that loads the stored record and skips the overwrite. Is that where the fix belongs in a pull request for core?
