package game

import "core:testing"

@(test)
test_board_clear :: proc(t: ^testing.T) {
	b: Board
	b.cells[0][0] = .Red
	board_clear(&b)
	testing.expect_value(t, b.cells[0][0], Cell.Empty)
}

@(test)
test_board_in_bounds :: proc(t: ^testing.T) {
	testing.expect(t, board_in_bounds(0, 0))
	testing.expect(t, board_in_bounds(BOARD_WIDTH - 1, BOARD_HEIGHT - 1))
	testing.expect(t, !board_in_bounds(-1, 0))
	testing.expect(t, !board_in_bounds(0, BOARD_HEIGHT))
}
