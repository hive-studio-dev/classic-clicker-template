extends Button

@onready var label = %CoinLabel
@onready var price_label = %PriceAuto

func _on_pressed() -> void:
	if GameManager.coins >= PriceManager.calculate_price_auto():
		# i recommend creating a proper formula; this is just a draft.
		GameManager.coins -= PriceManager.calculate_price_auto()
		GameManager.income_per_second += 1
		GameManager.auto_level += 1
		GameManager.miner_active = true
		
		label.text = FormatManager.format_number(GameManager.coins)
		price_label.text = FormatManager.format_number(PriceManager.calculate_price_auto())
		
		print(GameManager.miner_active)
