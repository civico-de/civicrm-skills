# What core maintainers push back on

Distilled from maintainer review on core pull requests in 2026; each rule
names pull requests where it came up. Read before choosing what to fix and
where, and when reviewing a change. Core's `AGENTS.md` ("Deprecated code")
states the general rule; this is how it plays out in review.

Contents: Whether to fix it · Where the fix goes · Types and input · UI and
strings · Scope and upgrades · Tests

## Whether to fix it

- Surfaces core is retiring (APIv3, CiviReport, Smarty-2 compatibility
  shims, long-broken hook parameters) get deprecation noise or removal,
  not fixes. Something broken for several releases without anyone noticing
  is a removal candidate: removing it is cleaner than repairing it
  (#38038, #37971, #38043, #38042, #37557, #37532). Exceptions are the
  ones `AGENTS.md` lists, and the pull request says why the fix cannot go
  into the replacement.
- A bug someone reported (lab issue, forum, client) outweighs one found by
  reading code. For one found by reading code or by an agent, the body
  says so and names who it breaks for; maintainers ask (#37971, #38038).
- The body says how to trigger the bug and whether it is a regression,
  with the introducing commit (#37736, #37549).

## Where the fix goes

- At the root, once, in the most generic layer that owns the behaviour.
  Rejected or reworked: a workaround on a workaround (#37818), a helper
  comparing submitted form values with the stored row (#37831), an empty
  `IN ()` handled per spec provider instead of in
  `Api4Query::createSQLClause()` (#36803), a value normalised downstream
  instead of where it originates (#38110), the same work called from two
  places (#37719), a new utility beside `CRM_Utils_File::restrictAccess()`
  instead of extending it (#37341), a second bootstrap path (#37061).
- Defaults live in the schema (`schema/*.entityType.php`), not in BAO
  code; a BAO default that disagrees with the schema is a bug (#37698).
- Write and delete logic: `writeRecord()` / `deleteRecord()` and the
  entity's pre/post hooks (`code-changes.md`, "Writing and deleting
  records"; #38440).
- A test-suite speed-up does not change runtime code (#37966).
- Code stays agnostic about the primary key name; read it from the entity's
  metadata rather than assuming `id` (#37815).

## Types and input

- APIv4 is strictly typed: only `TRUE` is true, not `'true'`, `1` or
  `'yes'`; only `NULL` is null. String input from the command line is
  parsed in `cv` (`Api4ArgParser`), not tolerated in core (#38072).
- Settings may cast `'0'`/`'1'` and, reluctantly, `'true'`/`'false'`;
  never `'yes'`/`'no'`, which would be supported forever (#38080).
- Writing the string `'null'` to clear a field is avoided; `''` clears it
  (#37979).

## UI and strings

- An icon-only button or link carries its name as
  `<span class="sr-only">…</span>` inside the element; Smarty templates use
  the `{icon}` block as documented in `framework/ui.md` (#38028, #38030).
- Theme (River Lea): CSS only, no JavaScript to fix a visual glitch; code
  for one CMS sits in a file for that CMS, so it can go when support for
  the CMS ends (#37671).
- English UI text quotes with double quotes, never escaped single quotes
  (#37380). A word that never varies is not a placeholder (#37373).
  Technical values such as encodings are not passed through `ts()`
  (#35083).

## Scope and upgrades

- One concern per pull request. When a reviewer can approve part of it,
  split that part out so the discussion stays with the contested change
  (#37957, #36391).
- An upgrade message moved to a newer version is removed from the older
  step; a direct upgrade across both would show it twice (#37430).
- Replace an index in one `ALTER TABLE … DROP INDEX …, ADD UNIQUE INDEX …`;
  a separate drop and add leaves the table without the index when the add
  fails (#38167).

## Tests

- Insert a new test method between methods that exist on every target
  branch, not at the end of the file: master usually has newer tests at
  the end, and the port conflicts there (#37778).
- No hard-coded ids in fixtures; create the record through the API
  (#38041).
