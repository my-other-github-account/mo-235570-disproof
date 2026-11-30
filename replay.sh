#!/bin/bash
set -eu
cd "$(dirname "$0")"
export LEAN_PATH="$PWD:${LEAN_PATH:-}"
lean -o OMAStatements/S_mo_235570.olean OMAStatements/S_mo_235570.lean
lean -o Solution.olean proofs/mo-235570.lean
printf 'import Solution\n#print axioms OMA.disproof\n' | lean --stdin
