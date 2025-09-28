# Main.gd (attach to main scene root Node2D)
extends Node2D

const PAUSE_SCREEN = preload("uid://cfkv10h2p3s8x")
const MAIN_MENU = preload("uid://dobo27pt7c43o")


# change this path if your hurtbox node is nested somewhere else
@export var hurtbox_node_path: NodePath = NodePath("Hurtbox")

func _ready() -> void:
	pass
		

func start_game():
	if get_tree().paused:
		continue_game()
		return
		
	SceneManager.transition_to_scene("Level1")
	
func exit_game():
	get_tree().quit()
	
func pause_game():
	get_tree().paused = true
	var pause_screen_instance = PAUSE_SCREEN.instantiate()
	get_tree().get_root().add_child(pause_screen_instance)
	
func main_menu():
	var main_menu_instance = MAIN_MENU.instantiate()
	get_tree().get_root().add_child(main_menu_instance)
	
func continue_game():
	get_tree().paused = false
 
