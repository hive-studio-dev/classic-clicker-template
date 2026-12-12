extends Button

func _on_pressed():
	GameManager.coins += GameManager.click_power
	%CoinLabel.text = FormatManager.format_number(GameManager.coins)
	print(GameManager.click_power)
