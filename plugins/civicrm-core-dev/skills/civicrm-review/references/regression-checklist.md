# Regression checklist

What broke CiviCRM core before, as questions for a review. Basis: the 1,077
issues labelled `regression` since 5.0 that have a merged fix
([list](https://jfilter.github.io/civicrm-code-age/bugs.html)), 772 causing
pull requests compared with as many random others of the same months. The
numbers say where regressions come from. That a check below would have found
them is this repository's judgement from reading the cases.

## Where to put the effort

- **More than 50 changed code lines:** 56 % of the causing pull requests, 26 % of
  the others. Click through these by hand, not only through their tests.
- **A new feature, also a small one:** 34 % against 19 %. Ask which existing
  screens, API calls and settings now also run through the new code.
- **No bonus for tests or discussion.** Causing pull requests changed a test
  and were discussed more often than others of equal size. Ask which *old*
  behaviour a test covers.
- **No malus for a refactoring** (29 % against 30 %) or for a merge by the
  author (16 % against 15 %).

## What to check in the diff

| Change in the diff | Check | Example issues |
|---|---|---|
| Code replaced or moved | List what the old code read, set and passed on (payment processor, mail, API, template variables) and find each item in the new code. | 7032, 6965, 7005, 6970 |
| New required argument, return type, removed function, other key or value format | Search all callers, also bundled extensions, templates, JavaScript and dynamic calls. | 7011, 6949, 6902, 6844 |
| Schema, default or upgrade step | Would it run on an old, untidy database: duplicates, columns from older versions, the oldest supported MariaDB? | 6948, 6947, 6915, 6867 |
| Fix for a regression | It needs a test for the reported case. Where a headless test would do, only 33 % of the fixes changed one. | |
| Change published with a security release | Test normal use of the changed places; it had no public review. | |

The numbers are issues on `lab.civicrm.org/dev/core`.

## In the review

- A row that applies and was not checked is listed as not verified.
- A missing item or caller is a finding only with a concrete failure scenario;
  the size or kind of a pull request alone never is one.
- A pull request that is the cause of one regression often has more: 137 of
  818 causes broke more than one thing. When reviewing the fix, look through
  the rest of the change that caused it.
