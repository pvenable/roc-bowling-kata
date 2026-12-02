Game :: {}.{
	new : Game
	new = Game.{}

	roll : Game, U64 -> Game
	roll = |game, _pins| game

	score : Game -> U64
	score = |_game| 0
}

roll_many : Game, U64, U64 -> Game
roll_many = |game, pins, times|
	List.repeat(pins, times).fold(game, Game.roll)

# Gutter game
expect Game.new |> roll_many(0, 20) |> Game.score == 0
