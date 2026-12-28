#!/usr/bin/env bash
# Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0.
set -euo pipefail
cd "$(dirname "$0")/.."
sha256sum -c FROZEN_STATEMENTS_SHA256SUMS
if rg -n -w 'sorry|admit|native_decide|axiom|unsafe|implemented_by|extern' Confocal RegistrySolution.lean Supporting.lean; then
  exit 1
fi
test "$(rg -c '^  sorry$' RegistryChallenge.lean)" = 1
lake build
lake build RegistryChallenge
report=$(lake env lean PrintAxioms.lean)
printf '%s\n' "$report"
python3 - "$report" <<'PY'
import pathlib
import re
import sys

expected = re.findall(r"^#print axioms (\S+)$", pathlib.Path("PrintAxioms.lean").read_text(), re.M)
reported = {}
for name, used in re.findall(r"'([^']+)' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)", sys.argv[1]):
    reported[name] = {word.strip() for word in used.split(",") if word.strip()}
allowed = {"propext", "Classical.choice", "Quot.sound"}
if not expected or set(reported) != set(expected) or any(deps - allowed for deps in reported.values()):
    sys.exit("Unexpected or missing declaration or logical dependency.")
print(f"Verified {len(reported)} named axiom reports.")
PY
