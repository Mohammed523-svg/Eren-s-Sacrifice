# Player.gd
extends CharacterBody2D

@export var speed: float = 300.0
const JUMP_VELOCITY := -400.0
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	# ensure the player body is in the "player" group
	add_to_group("player")
	print("[Player] ready, groups:", get_groups())

func _physics_process(delta: float) -> void:
	# apply gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# horizontal input: -1, 0, 1
	var direction := Input.get_axis("move_left", "move_right")

	# sprite flip & animation (optional)
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true

	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")

	# set horizontal velocity
	if direction != 0:
		velocity.x = direction * speed
	else:
		velocity.x = move_toward(velocity.x, 0, speed)

	# correct Godot 4 usage: move_and_slide() updates built-in velocity
	move_and_slide()
