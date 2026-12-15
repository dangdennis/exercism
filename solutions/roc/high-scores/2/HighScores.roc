HighScores :: {}.{
	latest : List(U64) -> Try(U64, _)
	latest = |scores| {
		# 		count = scores.len()
		# 		if count == 0 {
		# 			Err(ListWasEmpty)
		# 		} else {
		# 			match scores.get(count - 1) {
		# 				Ok(score) => Ok(score)
		# 				Err(_) => Err(ListWasEmpty)
		# 			}
		# 		}
		scores.last()
	}

	personal_best : List(U64) -> Try(U64, _)
	personal_best = |scores| {
		# 		if scores.len() == 0 {
		# 			return Err(ListWasEmpty)
		# 		}
		#
		# 		var $best = 0
		# 		for score in scores {
		# 			if score > $best {
		# 				$best = score
		# 			}
		# 		}
		#
		# 		Ok($best)

		scores.max()
	}

	personal_top_three : List(U64) -> List(U64)
	personal_top_three = |scores| {
	  # O(n) time, O(1) space
		scores.fold(
			[],
			|top_three, score| {
				top_three.append(score).sort_reversed().take_first(3)
			},
		)
	}
}
