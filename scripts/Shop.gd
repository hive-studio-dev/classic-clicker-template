extends Control

func _ready() -> void:
	%CoinLabel.text = str('coins:') + FormatManager.format_number( GameManager.coins)
	%PriceClick.text = FormatManager.format_number(PriceManager.calculate_price_click())
	%PriceAuto.text = FormatManager.format_number(PriceManager.calculate_price_auto())
	AutoMinerManager.miner_tick.connect(_on_miner_tick)
	
func _on_miner_tick():
	%CoinLabel.text = FormatManager.format_number(GameManager.coins)
	
