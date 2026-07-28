# blocks

A falling-block puzzle game in Odin, drawn with raylib. A parody of Block
Blast.

## Requirements

- [Odin](https://odin-lang.org/docs/install/) on your `PATH`
- Zed with the **Odin** extension installed, for autocomplete and highlighting

raylib ships inside Odin's `vendor` collection, so there is nothing else to
install.

## Quick start

```sh
./build.sh          # debug build
./build.sh release  # optimized build
./build/debug/blocks
```

In Zed, run `task: spawn` from the command palette and pick
**odin: build & run**.

## Layout

```
src/main.odin       window, frame loop, key bindings
src/game/           rules only, no raylib, testable headless
  board.odin        the playfield grid
  piece.odin        tetromino kinds, rotation, wall kicks
  bag.odin          shuffled piece generator
  game.odin         game state and the update step
src/render/         raylib drawing, reads game state and mutates nothing
build.sh            build script, rewrites compiler errors for Zed
ols.json            language server settings
odinfmt.json        formatter settings, applied on save
.zed/               tasks, debugger config, editor settings
```

`build/` is generated and gitignored.

## State

Scaffolding. The window opens and the loop runs, but `game.update` is empty and
most rules procs call `unimplemented()`. They panic loudly on purpose, so a
missing rule shows up the moment it is reached instead of failing quietly.

## Tasks

| Task | What it does |
| --- | --- |
| `odin: build & run` | debug build, then runs the binary |
| `odin: build (debug)` | `-debug -o:none` |
| `odin: build (release)` | `-o:speed -no-bounds-check` |
| `odin: check` | type check without producing a binary |
| `odin: test` | runs every `@(test)` proc in `src/game` |

## Debugging

`.zed/debug.json` launches `build/debug/blocks` under CodeLLDB. It has no build
step wired to it, so run a debug build first or it starts a stale binary.

The binary name appears in `build.sh`, `.zed/tasks.json`, and `.zed/debug.json`.
Change all three together.

## Why build.sh exists

Odin reports errors as `path/main.odin(12:5)`. Zed's terminal only turns
`path/file.odin:12:5` into a clickable link. `build.sh` pipes the compiler
through `sed` to rewrite the first form into the second.
