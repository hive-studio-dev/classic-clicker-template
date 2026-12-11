extends Button

@onready var label = %CoinLabel
@onready var price_label = %PriceClick

func _on_pressed() -> void:
	if GameManager.coins >= PriceManager.calculate_price_click():
		# i recommend creating a proper formula; this is just a draft.
		GameManager.coins -= PriceManager.calculate_price_click()
		GameManager.click_power += 1
		GameManager.click_level += 1
		
		label.text = FormatManager.format_number(GameManager.coins)
		price_label.text = FormatManager.format_number(PriceManager.calculate_price_click())

		
		
