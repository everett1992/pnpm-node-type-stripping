node.js supports running a subset of typescript nativly, but for _reasons_ they don't allow this feature for files in node_modules.

A caveat is that node wants to support npm workspaces, where local sub packages are required thru node_modules.
To do so they check the real path of the file, and will type strip it if it's not within node_modules.

This works in pnpm workspaces, but breaks in pnpm deploy. This repo demonstrates that behavior.
