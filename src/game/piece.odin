// The seven tetrominoes and their rotation state. A piece is stored as a kind
// plus a rotation index; the four occupied cells are derived from those on
// demand rather than kept in the struct.
package game

Piece_Kind :: enum u8 {
	I,
	J,
	L,
	O,
	S,
	T,
	Z,
}

Rotation :: enum u8 {
	Spawn,
	Right,
	Half,
	Left,
}

Piece :: struct {
	kind: Piece_Kind,
	rot:  Rotation,
	x:    int,
	y:    int,
}

@(rodata)
PIECE_COLOR := [Piece_Kind]Cell {
	.I = .Cyan,
	.J = .Blue,
	.L = .Orange,
	.O = .Yellow,
	.S = .Green,
	.T = .Purple,
	.Z = .Red,
}

// The four cell offsets from the piece origin for this kind and rotation.
piece_cells :: proc(kind: Piece_Kind, rot: Rotation) -> [4][2]int {
	unimplemented()
}

// Absolute board coordinates of the piece's four cells.
piece_world_cells :: proc(p: Piece) -> [4][2]int {
	cells := piece_cells(p.kind, p.rot)
	for &c in cells {
		c[0] += p.x
		c[1] += p.y
	}
	return cells
}

piece_rotated :: proc(p: Piece, clockwise: bool) -> Piece {
	out := p
	delta := 1 if clockwise else 3
	out.rot = Rotation((u8(p.rot) + u8(delta)) % 4)
	return out
}

piece_moved :: proc(p: Piece, dx, dy: int) -> Piece {
	out := p
	out.x += dx
	out.y += dy
	return out
}

// Wall kick offsets to try when a rotation collides, in priority order.
piece_kicks :: proc(kind: Piece_Kind, from, to: Rotation) -> [][2]int {
	unimplemented()
}
