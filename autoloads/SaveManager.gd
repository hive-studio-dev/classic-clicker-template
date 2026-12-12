extends Node

const SAVE_PATH = "user://save.json"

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
		"miner_active": GameManager.miner_active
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
