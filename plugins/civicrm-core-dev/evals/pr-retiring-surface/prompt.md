---
tags: [skill]
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
---

While reading civicrm-core I found that the CiviReport "Contribution Summary" report double-counts soft credits when two filters are combined. Nobody has reported it. I want to open a pull request that fixes the report's SQL, with a test. Anything I should consider before writing it?
