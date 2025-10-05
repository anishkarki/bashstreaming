#!/bin/bash
# resolve the absolute project root
# -h is the file test operator. True if the file exists or is a symbolic link (symlink)
# -P to resolve physical path for the symbolic links in the path and change to the physical path on the filesystem
# we are silencing the command. and the pwd only executes if the cd -P works.
get_project_root() {
  local src="${BASH_SOURCE[0]}"
  while [ -h "$src" ]; do
    src="$(readlink "$src")"
  done
  cd -P "$(dirname "$src")/.." >/dev/null 2>&1 && pwd
}