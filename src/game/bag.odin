// Piece generator. Draws from a shuffled bag of all seven kinds so a player
// never sees a long drought of one shape.
package game

Bag :: struct {
	kinds: [7]Piece_Kind,
	index: int,
	seed:  u64,
}

// Leaves the bag drained so the first draw refills and shuffles.
bag_init :: proc(b: ^Bag, seed: u64) {
	b^ = {}
	b.seed = seed
	b.index = len(b.kinds)
	for kind, i in Piece_Kind {
		b.kinds[i] = kind
	}
}

bag_next :: proc(b: ^Bag) -> Piece_Kind {
	unimplemented()
}

bag_refill :: proc(b: ^Bag) {
	unimplemented()
}
