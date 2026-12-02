Game :: { rolls : List(U64) }.{
	new : Game
	new = Game.{ rolls: [] }

	roll : Game, U64 -> Game
	roll = |game, pins| Game.{ rolls: game.rolls.append(pins) }

	score : Game -> U64
	score = |{ rolls }| score_frames(10, rolls, 0)
}

score_frames : U64, List(U64), U64 -> U64
score_frames = |frames_left, rolls, acc| {
	if frames_left == 0 {
		acc
	} else {
		match rolls {
			[10, second, third, ..] =>
				score_frames(frames_left - 1, rolls.drop_first(1), acc + 10 + second + third)

			[first, second, third, ..] if first + second == 10 =>
				score_frames(frames_left - 1, rolls.drop_first(2), acc + 10 + third)

			[first, second, .. as rest] =>
				score_frames(frames_left - 1, rest, acc + first + second)

			_ => acc
		}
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
	|> Game.roll(1)
	|> Game.roll(9) # spare, should bonus next roll
	|> roll_many(1, 18)
	|> Game.score == 29

# Strike
expect Game.new
	|> Game.roll(10)
	|> roll_many(1, 18)
	|> Game.score == 30

# Perfect game
expect Game.new
	|> roll_many(10, 12)
	|> Game.score == 300
