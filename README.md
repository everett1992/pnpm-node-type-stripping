node.js supports running a subset of typescript nativly, but for _reasons_ they don't allow this feature for files in node_modules.

A caveat is that node wants to support npm workspaces, where local sub packages are required thru node_modules.
To do so they check the real path of the file, and will type strip it if it's not within node_modules.

This works in pnpm workspaces, but breaks in pnpm deploy. This repo demonstrates that behavior.

Read or run `repro.sh` steps to reproduce.

This difference between workspace and deploy structure
```
bin/node_modules/lib -> ../../lib
out/node_modules/lib -> .pnpm/lib@file++++lib/node_modules/lib
```

cause this error in out/index.ts, but not bin/index.ts

```
Error [ERR_UNSUPPORTED_NODE_MODULES_TYPE_STRIPPING]: Stripping types is currently unsupported for files under node_modules, for "file:///out/node_modules/.pnpm/lib@file++++lib/node_modules/lib/index.ts"
```
