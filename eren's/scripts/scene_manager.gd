extends Node

var scenes : Dictionary = {
	"Level1": "res://eren's/levels/level1.tscn",
	"Level2": "res://eren's/levels/level2.tscn"
}

func transition_to_scene(level : String):
	if scenes.has(level):
		var scene_path = scenes[level]
		await get_tree().create_timer(1.0).timeout
		get_tree().change_scene_to_file(scene_path)
	else:
		Game.main_menu()
