// Game state and the update that drives it. This package holds the rules and
// nothing else. It never imports raylib, so every rule here is testable
// headless and the renderer stays a pure reader of this state.
package game

Phase :: enum {
	Menu,
	Playing,
	Paused,
	Game_Over,
}

// One frame of player intent, already debounced by the caller. The rules layer
// does not know what a key is.
Input :: struct {
	move_left:  bool,
	move_right: bool,
	soft_drop:  bool,
	hard_drop:  bool,
	rotate_cw:  bool,
	rotate_ccw: bool,
	hold:       bool,
	pause:      bool,
}

Game :: struct {
	board:      Board,
	bag:        Bag,
	current:    Piece,
	next:       Piece_Kind,
	held:       Maybe(Piece_Kind),
	hold_used:  bool,
	phase:      Phase,
	score:      int,
	lines:      int,
	level:      int,
	fall_timer: f32,
}

init :: proc(g: ^Game, seed: u64) {
	g^ = {}
	g.phase = .Menu
	g.level = 1
	bag_init(&g.bag, seed)
}

update :: proc(g: ^Game, input: Input, dt: f32) {
	// Rules go here. Left empty so the window and loop can be run before any
	// of them exist.
}

// Seconds between gravity steps at the current level.
fall_interval :: proc(level: int) -> f32 {
	unimplemented()
}

score_for_lines :: proc(count, level: int) -> int {
	unimplemented()
}

// Where the piece would land if dropped from its current position.
ghost_piece :: proc(g: ^Game) -> Piece {
	unimplemented()
}
