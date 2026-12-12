extends Node

const BASE_CLICK = 10
const BASE_AUTO = 15
const BASE_PRESTIGE = 10_000

var auto_multiplier = 1.12
var click_multiplier = 1.15
var prestige_multiplier = 2.00

func calculate_price_click():
	var click_price = BASE_CLICK * pow(click_multiplier, GameManager.click_level)
	return click_price
	
func calculate_price_auto():
	var auto_price = BASE_AUTO * pow(auto_multiplier, GameManager.auto_level)
	return auto_price

func calculate_price_prestige():
	var prestige_price = BASE_PRESTIGE * pow(prestige_multiplier, GameManager.prestige_count)
	return prestige_price
