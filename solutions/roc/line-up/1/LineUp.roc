LineUp :: {}.{
	format : Str, U64 -> Str
	format = |name, rank| {
		ordinal_numeral = match rank % 10 {
			1 if !rank.to_str().ends_with("11") => "${rank.to_str()}st"
			2 if !rank.to_str().ends_with("12") => "${rank.to_str()}nd"
			3 if !rank.to_str().ends_with("13") => "${rank.to_str()}rd"
			_ => "${rank.to_str()}th"
		}

		"${name}, you are the ${ordinal_numeral} customer we serve today. Thank you!"
	}
}
