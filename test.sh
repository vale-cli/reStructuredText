#!/bin/sh
#
# Every rule's own cases, and each module's, run with `vale test`.
set -eu

root=$(cd "$(dirname "$0")" && pwd)
vale=${VALE:-vale}

cd "$root" && "$vale" test reStructuredText
