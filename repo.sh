#!/usr/bin/env bash
set -euo pipefail


echo "pnpm deploying ./bin to out"
rm -rf out
pnpm --filter ./bin deploy out
printf '\n\n\n'

echo "Different links:"
ls -la bin/node_modules/lib out/node_modules/lib
printf '\n\n\n'

echo "Type stripping works in pnpm workspace"
node bin/index.ts
printf '\n\n\n'

echo "Type stripping does not work in deployed directory"
node out/index.ts

