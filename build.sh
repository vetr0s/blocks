#!/usr/bin/env bash
# Build script for this Odin project.
#
#   ./build.sh            -> debug build
#   ./build.sh debug
#   ./build.sh release
#
# Compiler diagnostics are rewritten from Odin's native format
#     /path/main.odin(12:5) Error: ...
# into
#     /path/main.odin:12:5 Error: ...
# because Zed's terminal only detects file:line:col when making paths
# clickable. This is the Zed equivalent of Sublime's "file_regex".

set -euo pipefail

START_TIME=$(date +%s.%N)

MODE="${1:-debug}"
# Mirrored in .zed/tasks.json and .zed/debug.json. Change all three together
# or the debugger will silently launch a stale binary from the old path.
NAME="blocks"
SRC="src"
OUT_DIR="build/$MODE"

case "$MODE" in
    debug)
        FLAGS=(-debug -o:none)
        ;;
    release)
        FLAGS=(-o:speed -no-bounds-check)
        ;;
    *)
        echo "usage: $0 [debug|release]" >&2
        exit 2
        ;;
esac

mkdir -p "$OUT_DIR"

odin build "$SRC" -out:"$OUT_DIR/$NAME" "${FLAGS[@]}" 2>&1 \
    | sed -E 's/^(.+)\(([0-9]+):([0-9]+)\)/\1:\2:\3/'

echo "built $OUT_DIR/$NAME"

# Build timer output
END_TIME=$(date +%s.%N)
ELAPSED=$(echo "$END_TIME - $START_TIME" | bc)
printf "[Finished in %.3fs]\n" "$ELAPSED"
