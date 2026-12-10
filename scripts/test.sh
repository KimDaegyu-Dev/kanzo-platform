#!/usr/bin/env bash
# Every unit test in the repository. test_sync_hermes_env needs ruamel.yaml.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export PYTHONDONTWRITEBYTECODE=1
status=0
for dir in platform/kanzo-agent-worker platform/kanzo-sandbox \
  platform/kanzo-agent-worker/skills/human-agent-report/tests images/kanzo-agent-worker; do
  echo "== $dir"
  PYTHONPATH="$root/platform/kanzo-agent-worker" python3 -m unittest discover -q -s "$root/$dir" -t "$root/$dir" || status=1
done
exit "$status"
