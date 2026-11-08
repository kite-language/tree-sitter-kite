#!/bin/bash
# Sets the version in every place it appears (package.json, tree-sitter.json, Cargo.toml).
# It only edits files: it never runs git.   usage: scripts/bump-version.sh 0.3.0
set -euo pipefail
V="${1:?usage: $0 X.Y.Z}"
cd "$(dirname "$0")/.."
python3 - "$V" <<'PY'
import json, re, sys
v = sys.argv[1]
for p, fn in (("package.json", lambda d: d.__setitem__("version", v)),
              ("tree-sitter.json", lambda d: d["metadata"].__setitem__("version", v))):
    d = json.load(open(p)); fn(d); json.dump(d, open(p, "w"), indent=2); open(p, "a").write("\n")
s = open("Cargo.toml").read()
open("Cargo.toml", "w").write(re.sub(r'(?m)^version = ".*"', f'version = "{v}"', s, count=1))
PY
echo "version set to $V (edit CHANGELOG.md, then commit yourself)"
