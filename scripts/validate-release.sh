#!/bin/sh
# Checks dist/ against manifest.json: every enabled file exists, is signed
# (AEA1 header) and matches its sha256.
set -eu
cd "$(dirname "$0")/.."
python3 -I - <<'PY'
import hashlib, json, os, sys
m = json.load(open("manifest.json"))
bad = 0
for s in m["shortcuts"]:
    if not s["enabled"]:
        continue
    f = os.path.join("dist", s["file"])
    if not os.path.exists(f):
        print("missing", f); bad += 1; continue
    data = open(f, "rb").read()
    if data[:4] != b"AEA1":
        print("not signed", f); bad += 1
    if hashlib.sha256(data).hexdigest() != s["sha256"]:
        print("sha256 mismatch", f); bad += 1
    if not s["github_url"].endswith("/" + s["file"]):
        print("github_url does not name", s["file"]); bad += 1
print("ok" if not bad else f"{bad} problem(s)")
sys.exit(1 if bad else 0)
PY
