#!/usr/bin/env node
// Builds each Claude Code agent from its frontmatter in claude-agents/ and the
// instructions a skill ships as a reference file, which every agent host can read.
// Usage: node scripts/sync-agents.mjs [--check]

import {readFileSync, writeFileSync} from 'node:fs';

const plugin = new URL('../plugins/civicrm-core-dev/', import.meta.url);
const agents = {
  'review-verifier': 'civicrm-review',
  'regression-triage': 'civicrm-release-regressions',
};
const check = process.argv.includes('--check');
let stale = 0;

for (const [agent, skill] of Object.entries(agents)) {
  const agentFile = new URL(`claude-agents/${agent}.md`, plugin);
  const current = readFileSync(agentFile, 'utf8');
  const frontmatter = current.match(/^---\n[\s\S]*?\n---\n/);
  if (!frontmatter) throw new Error(`agents/${agent}.md has no frontmatter`);
  const instructions = readFileSync(new URL(`skills/${skill}/references/${agent}.md`, plugin), 'utf8');
  const wanted = `${frontmatter[0]}\n${instructions}`;
  if (wanted === current) continue;
  stale++;
  if (check) console.error(`agents/${agent}.md differs from skills/${skill}/references/${agent}.md`);
  else writeFileSync(agentFile, wanted);
}
if (check && stale) process.exit(1);
