extends Control


func _ready() -> void:
	%CoinLabel.text = FormatManager.format_number(GameManager.coins)
	
	AutoMinerManager.miner_tick.connect(_on_miner_tick)
	
func _on_miner_tick():
	%CoinLabel.text = FormatManager.format_number(GameManager.coins)
