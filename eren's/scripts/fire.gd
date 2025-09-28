# fire.gd
extends Area2D

@export var debug: bool = true

func _ready() -> void:
	monitoring = true
	monitorable = true
	if debug:
		print("[Fire] ready - layer:", collision_layer, " mask:", collision_mask, " monitoring:", monitoring)

	# Connect signals (safe even if already connected in editor)
	if not is_connected("body_entered", Callable(self, "_on_fire_body_entered")):
		connect("body_entered", Callable(self, "_on_fire_body_entered"))
	if not is_connected("area_entered", Callable(self, "_on_fire_area_entered")):
		connect("area_entered", Callable(self, "_on_fire_area_entered"))

func _on_fire_body_entered(body: Node) -> void:
	if debug:
		print("[Fire] body_entered ->", body.name, " class=", body.get_class(), " groups=", body.get_groups())
	# If the entering physics body is the player (or in "player" group)
	if body.is_in_group("player") or body is CharacterBody2D:
		print("-1")  # player hit

func _on_fire_area_entered(area: Area2D) -> void:
	if debug:
		print("[Fire] area_entered ->", area.name, " class=", area.get_class(), " groups=", area.get_groups())
	# If the entering area belongs to the player's hurtbox group
	if area.is_in_group("player_hurtbox"):
		print("-1")  # hurtbox hit
