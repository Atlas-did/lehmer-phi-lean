#!/usr/bin/env bash
# Windows/Git Bash adapter. The repository checker itself remains unchanged.
pwd() { builtin pwd -W; }
export -f pwd
export PATH=/d/MathResearch/notes/checker-bin:$PATH
export OMA_FC=D:/MathResearch/lean/platform-check/formal-conjectures-9097e2f90e66d2f6244209cb1c07f7120d17ec53
cd /d/MathResearch/repos/platform-repo/open-math-agents-main || exit 2
exec bash tools/check.sh proofs/mo-181683.R2.H1.lean D:/MathResearch/results/defect-official-local-verdict.json
