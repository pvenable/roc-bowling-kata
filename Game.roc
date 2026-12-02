Game :: { rolls : List(U64) }.{
	new : Game
	new = Game.{ rolls: [] }

	roll : Game, U64 -> Game
	roll = |game, pins| Game.{ rolls: game.rolls.append(pins) }

	score : Game -> U64
	score = |{ rolls }| List.sum(rolls)
}

roll_many : Game, U64, U64 -> Game
roll_many = |game, pins, times|
	List.repeat(pins, times).fold(game, Game.roll)

# Gutter game
expect Game.new |> roll_many(0, 20) |> Game.score == 0

# Open frames
expect Game.new |> roll_many(1, 20) |> Game.score == 20
