extends Node

func _ready() -> void:
	
	var time_save = Timer.new()
	time_save.wait_time = 5
	add_child(time_save)
	time_save.timeout.connect(save_time_out)
	time_save.start()
	
	SaveManager.load_game()
	
func save_time_out():
	SaveManager.save_game()
	
var coins: float = 0
var gems: float = 0

var click_multiplier = 1.15
const BASE_POWER = 1
var click_power = 1
var click_level = 0

var income_per_second = 0
var auto_level = 0
var miner_active = false

var prestige_count = 0
