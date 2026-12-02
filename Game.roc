Game :: { rolls : List(U64) }.{
	new : Game
	new = Game.{ rolls: [] }

	roll : Game, U64 -> Game
	roll = |game, pins| Game.{ rolls: game.rolls.append(pins) }

	score : Game -> U64
	score = |{ rolls }| score_frames(10, rolls)
}

score_frames : U64, List(U64) -> U64
score_frames = |count, rolls| {
	if count == 0 {
		0
	} else if rolls.take_first(2).sum() == 10 {
		rest = rolls.drop_first(2)
		10 + rest.get(0).ok_or(0) + score_frames(count - 1, rest)
	} else {
		rolls.take_first(2).sum() + score_frames(count - 1, rolls.drop_first(2))
	}
}

roll_many : Game, U64, U64 -> Game
roll_many = |game, pins, times|
	List.repeat(pins, times).fold(game, Game.roll)

# Gutter game
expect Game.new |> roll_many(0, 20) |> Game.score == 0

# Open frames
expect Game.new |> roll_many(1, 20) |> Game.score == 20

# Spare
expect Game.new
	.roll(1).roll(9) # spare, should bonus next roll
	|> roll_many(1, 18)
	|> Game.score == 29
