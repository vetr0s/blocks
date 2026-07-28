// Entry point. Owns the window, the frame loop, and the mapping from keys to
// game.Input. Keeping the bindings here means the rules package never has to
// know that raylib exists.
package main

import "core:time"
import "game"
import "render"
import rl "vendor:raylib"

WINDOW_WIDTH :: 640
WINDOW_HEIGHT :: 800
WINDOW_TITLE :: "blocks"

main :: proc() {
	rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, WINDOW_TITLE)
	defer rl.CloseWindow()
	rl.SetTargetFPS(60)

	g: game.Game
	game.init(&g, u64(time.now()._nsec))

	for !rl.WindowShouldClose() {
		game.update(&g, read_input(), rl.GetFrameTime())

		rl.BeginDrawing()
		render.draw(&g)
		rl.EndDrawing()
	}
}

read_input :: proc() -> game.Input {
	return game.Input {
		move_left = rl.IsKeyPressed(.LEFT),
		move_right = rl.IsKeyPressed(.RIGHT),
		soft_drop = rl.IsKeyDown(.DOWN),
		hard_drop = rl.IsKeyPressed(.SPACE),
		rotate_cw = rl.IsKeyPressed(.UP),
		rotate_ccw = rl.IsKeyPressed(.Z),
		hold = rl.IsKeyPressed(.C),
		pause = rl.IsKeyPressed(.P),
	}
}
