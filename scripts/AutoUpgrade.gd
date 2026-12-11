extends Button

@onready var label = %CoinLabel
@onready var price_label = %PriceAuto

func _on_pressed() -> void:
	if GameManager.coins >= PriceManager.calculate_price_auto():
		# i recommend creating a proper formula; this is just a draft.
		GameManager.coins -= PriceManager.calculate_price_auto()
		GameManager.auto_power += 1
		GameManager.auto_level += 1
		
		if GameManager.miner_active == false:
			GameManager.miner_active = true
			GameManager.auto_power = 1
		
		label.text = FormatManager.format_number(GameManager.coins)
		price_label.text = FormatManager.format_number(PriceManager.calculate_price_auto())
		
		print(GameManager.miner_active)
