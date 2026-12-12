extends Node

func format_number(number: float) -> String:
	if number < 1000:
		return str(int(number))
		
	var suffixes = ["", "K", "M", "B", "AA", "AB", "AC", "AD", "AE", "AF", "AG", "AH", "AI", "AJ", "AK", "AL", "AM", "AN", "AO", "AP", "AQ", "AR", "AS", "AT", "AU", "AV", "AW", "AX", "AY", "AZ"] 
	var suffix_index = 0
	# max number 10^308 ~ , please use plugin BigNumber
	while number >= 1000 and suffix_index < suffixes.size() - 1:
		number /= 1000.0
		suffix_index += 1

	return "%.1f%s" % [number, suffixes[suffix_index]]
