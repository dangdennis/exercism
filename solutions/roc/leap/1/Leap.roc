Leap :: {}.{
	is_leap_year : I64 -> Bool
	is_leap_year = |year| {
		if year % 4 == 0 {
		  if year % 100 == 0 and year % 400 != 0 {
				False
			} else {
			  True
			}
		} else {
		  False
		}
	}
}
