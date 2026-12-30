#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../plugins/civicrm-core-dev"
script=skills/civicrm-ci-results/scripts/jenkins.sh
gh() {
  if [ "$1" = pr ]; then echo abc
  else printf 'tests\037success\037ok\037https://example.org/batch\n'; fi
}
curl() {
  if [ "${FAILED:-0}" = 0 ]; then
    echo '<div id="title-failed">Failed Jobs (0)</div>'
  elif [[ $* == *testReport* ]]; then
    cat >/dev/null
    echo '{"suites":[{"cases":[{"className":"Widget","name":"example","status":"FAILED"}]}]}'
  else
    echo '<div id="title-failed">Failed Jobs (2)</div>'
    for build in 1 2; do
      echo '<tr><td><a href="https://test.civicrm.org/job/Test/'"$build"'"><code>suite</code></a></td><td><div>1 failed</div></td><td><div role="group"></div></td></tr>'
    done
  fi
}
export -f gh curl
export CIVICRM_JENKINS_USER=test CIVICRM_JENKINS_TOKEN='' CIVICRM_JENKINS_TOKEN_COMMAND=false
bash "$script" pr 1 | grep 'tests: success'
rc=0
bash "$script" pr invalid 2>/dev/null || rc=$?
[ "$rc" = 2 ]
export FAILED=1
rc=0
out=$(bash "$script" pr 1 2>&1) || rc=$?
[[ $rc = 3 && $out == *'Test #1'* && $out == *'Test #2'* && $out == *'TOKEN_COMMAND failed'* ]]
CIVICRM_JENKINS_TOKEN_COMMAND='echo fixture' bash "$script" pr 1 | grep 'Widget::example'
rc=0
bash evals/run-toggle-fix/ck run standalone-master --name 2>/dev/null || rc=$?
[ "$rc" = 2 ]
