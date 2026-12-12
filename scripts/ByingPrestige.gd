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
		
		GameManager.prestige_count += 1
		
		var raw_reward = GameManager.coins / 10000.0 

		var reward = int(round(raw_reward)) 
		
		GameManager.gems += reward
		
		SaveManager.save_game()
		
		get_tree().reload_current_scene()
