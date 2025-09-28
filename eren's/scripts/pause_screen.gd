extends CanvasLayer




func _on_continue_pressed() -> void:
	Game.continue_game()
	queue_free()


func _on_main_menu_pressed() -> void:
	Game.main_menu()
	queue_free()
