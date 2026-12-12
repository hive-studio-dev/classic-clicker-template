extends Button

func _on_pressed() -> void:
	if GameManager.coins >= PriceManager.calculate_price_prestige():
		DirAccess.remove_absolute(SaveManager.SAVE_PATH)
		GameManager.coins = 0

		GameManager.click_multiplier = 1.15

		GameManager.click_power = 1
		GameManager.click_level = 0

		GameManager.income_per_second = 0
		GameManager.auto_level = 0
		GameManager.miner_active = false
		
		SaveManager.save_game()
		
		get_tree().reload_current_scene()
