// The playfield grid. A cell is either empty or holds the colour of a locked
// piece, which is all the renderer needs to know about it. Row 0 is the top of
// the field, so gravity moves a piece toward increasing y.
package game

BOARD_WIDTH :: 10
BOARD_HEIGHT :: 20

Cell :: enum u8 {
	Empty,
	Cyan,
	Blue,
	Orange,
	Yellow,
	Green,
	Purple,
	Red,
}

Board :: struct {
	cells: [BOARD_HEIGHT][BOARD_WIDTH]Cell,
}

board_clear :: proc(b: ^Board) {
	b^ = {}
}

board_in_bounds :: proc(x, y: int) -> bool {
	return x >= 0 && x < BOARD_WIDTH && y >= 0 && y < BOARD_HEIGHT
}

board_at :: proc(b: ^Board, x, y: int) -> Cell {
	if !board_in_bounds(x, y) {
		return .Empty
	}
	return b.cells[y][x]
}

// True when the piece at its current position and rotation overlaps a locked
// cell or leaves the field.
board_collides :: proc(b: ^Board, p: Piece) -> bool {
	unimplemented()
}

// Writes the piece into the grid. The piece is dead after this.
board_lock :: proc(b: ^Board, p: Piece) {
	unimplemented()
}

// Indices of every fully filled row, top to bottom.
board_full_rows :: proc(b: ^Board, out: ^[dynamic]int) {
	unimplemented()
}

// Removes the given rows and drops everything above them down.
board_collapse :: proc(b: ^Board, rows: []int) {
	unimplemented()
}
