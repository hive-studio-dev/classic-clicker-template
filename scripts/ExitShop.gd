extends Button

const exit = "res://scenes/GamePlay.tscn"
func _on_pressed() -> void:
	get_tree().change_scene_to_file(exit)
