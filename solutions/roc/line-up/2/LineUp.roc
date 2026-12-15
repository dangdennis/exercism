LineUp :: {}.{
    format : Str, U64 -> Str
    format = |name, rank| {
        last_two = rank % 100
        suffix = match rank % 10 {
            1 if last_two != 11 => "st"
            2 if last_two != 12 => "nd"
            3 if last_two != 13 => "rd"
            _ => "th"
        }

        "${name}, you are the ${rank.to_str()}${suffix} customer we serve today. Thank you!"
    }
}
