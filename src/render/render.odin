// Draws game state with raylib. Everything here reads the game and mutates
// nothing, so the rules layer can be replaced or tested without touching it.
package render

import "../game"
import rl "vendor:raylib"

CELL_SIZE :: 32
BOARD_X :: 32
BOARD_Y :: 48

BOARD_PIXEL_WIDTH :: game.BOARD_WIDTH * CELL_SIZE
BOARD_PIXEL_HEIGHT :: game.BOARD_HEIGHT * CELL_SIZE

BACKGROUND_COLOR :: rl.Color{16, 16, 20, 255}
GUTTER_COLOR :: rl.Color{40, 40, 48, 255}

@(rodata)
CELL_COLOR := [game.Cell]rl.Color {
	.Empty  = {24, 24, 28, 255},
	.Cyan   = {40, 200, 220, 255},
	.Blue   = {50, 90, 220, 255},
	.Orange = {230, 140, 40, 255},
	.Yellow = {230, 210, 50, 255},
	.Green  = {70, 200, 90, 255},
	.Purple = {160, 70, 200, 255},
	.Red    = {220, 60, 60, 255},
}

draw :: proc(g: ^game.Game) {
	rl.ClearBackground(BACKGROUND_COLOR)
	draw_board(&g.board)
	draw_piece(g.current)
	draw_hud(g)
}

draw_board :: proc(b: ^game.Board) {
	rl.DrawRectangle(BOARD_X, BOARD_Y, BOARD_PIXEL_WIDTH, BOARD_PIXEL_HEIGHT, GUTTER_COLOR)

	for row, y in b.cells {
		for cell, x in row {
			draw_cell(x, y, CELL_COLOR[cell])
		}
	}
}

// Takes a colour rather than a Cell so the ghost can pass a faded one through.
// Clips to the field because pieces spawn partly above row 0.
draw_cell :: proc(x, y: int, color: rl.Color) {
	if !game.board_in_bounds(x, y) {
		return
	}

	rl.DrawRectangle(
		BOARD_X + i32(x) * CELL_SIZE + 1,
		BOARD_Y + i32(y) * CELL_SIZE + 1,
		CELL_SIZE - 2,
		CELL_SIZE - 2,
		color,
	)
}

draw_piece :: proc(p: game.Piece) {
	// Stub. Uses game.piece_world_cells once rotation tables exist.
}

draw_ghost :: proc(p: game.Piece) {
	// Stub. Same cells as draw_piece, drawn as an outline.
}

draw_hud :: proc(g: ^game.Game) {
	// Stub. Score, level, line count, next and held piece.
}
