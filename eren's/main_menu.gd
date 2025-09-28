extends CanvasLayer


func _on_play_pressed() -> void:
	Game.start_game()
	queue_free()


func _on_exit_pressed() -> void:
	Game.exit_game()
