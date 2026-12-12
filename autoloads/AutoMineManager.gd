extends Node

signal miner_tick

var miner_timer = Timer.new()

func _ready() -> void:
	miner_timer.wait_time = 1
	add_child(miner_timer)
	miner_timer.timeout.connect(miner_timer_out)

func _process(_delta: float) -> void:
	if GameManager.miner_active == true and miner_timer.is_stopped():
		miner_timer.start()

func miner_timer_out():
	GameManager.coins += GameManager.income_per_second
	miner_tick.emit()
