extends Node2D

@export var next_scene : String

func _on_area_2d_body_entered(body: Node2D) -> void:
	print("Collided with:", body.name, "Type:", body.get_class())

	if body is CharacterBody2D:   # detects player by type
		print("Player entered door:", body.name)
		body.queue_free()  # remove player sprite (optional)

		await get_tree().create_timer(1.0).timeout

		# Get the current scene name (matches dictionary keys: "Level1", "Level2")
		var current_scene_name = get_tree().current_scene.name
		print("Current Scene:", current_scene_name)

		if current_scene_name == "Level2":   # 👈 special condition
			print("Game ends at Level 2 door → Going to Main Menu")
			Game.main_menu()
		else:
			print("Transitioning to:", next_scene)
			SceneManager.transition_to_scene(next_scene)
