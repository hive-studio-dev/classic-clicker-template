extends Node

const SAVE_PATH = "user://save.json"
var offline_income: int = 0
var seconds_offline_total: int = 0

func save_data(data: Dictionary):
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		print("Ошибка сохранения!")
		return
	var json_string = JSON.stringify(data)
	file.store_string(json_string)
	file.close()
	print("Игра сохранена!")
	
func load_data() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return {}
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		print("Ошибка загрузки!")
		return {}
	var json_string = file.get_as_text()
	var data = JSON.parse_string(json_string)
	file.close()
	if data == null:
		print("Файл повреждён!")
		return {}
	return data

func save_game():
	var data = {
		"coins": GameManager.coins,
		"click_level": GameManager.click_level,
		"auto_level": GameManager.auto_level,
		"income_per_second": GameManager.income_per_second,
		"click_power": GameManager.click_power,
		"miner_active": GameManager.miner_active,
		"last_save_time": Time.get_unix_time_from_system()
	}

	save_data(data)

func load_game():
	var data = SaveManager.load_data()
	if data.is_empty():
		print("Сохранений нет")  
		return
	
	GameManager.coins = data.get("coins", 0)
	GameManager.click_level = data.get("click_level", 1)
	GameManager.auto_level = data.get("auto_level", 1)
	GameManager.income_per_second = data.get("income_per_second", 0)
	GameManager.click_power = data.get("click_power", 1)
	GameManager.miner_active = data.get("miner_active", false)
	
	var last_save_time = data.get("last_save_time", 0)
	if last_save_time > 0:
		var current_time = Time.get_unix_time_from_system()
		var seconds_offline = current_time - last_save_time
		var max_seconds = 7200
		if seconds_offline > max_seconds:
			seconds_offline = max_seconds
		offline_income = GameManager.income_per_second * seconds_offline
		seconds_offline_total = seconds_offline
		GameManager.coins += offline_income 
