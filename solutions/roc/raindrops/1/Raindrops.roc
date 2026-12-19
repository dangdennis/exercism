Raindrops :: {}.{
	convert : U64 -> Str
	convert = |number| {
		match (number % 3 == 0, number % 5 == 0, number % 7 == 0) {
			(True, True, True) => "PlingPlangPlong"
			(True, True, False) => "PlingPlang"
			(True, False, True) => "PlingPlong"
			(True, False, False) => "Pling"
			(False, True, True) => "PlangPlong"
			(False, True, False) => "Plang"
			(False, False, True) => "Plong"
			(False, False, False) => number.to_str()
		}
	}
}
