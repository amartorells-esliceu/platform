extends CharacterBody2D

const SPEED := 120.0
const JUMP_VELOCITY := -360.0
const GRAVITY := 1000.0

@onready var sprite: Sprite2D = $Sprite2D

var _walk_time := 0.0
var _w_was_down := false


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += GRAVITY * delta

	var dir := Input.get_axis("ui_left", "ui_right")
	dir += float(Input.is_physical_key_pressed(KEY_D))
	dir -= float(Input.is_physical_key_pressed(KEY_A))
	dir = clampf(dir, -1.0, 1.0)

	velocity.x = dir * SPEED
	if dir != 0.0:
		sprite.flip_h = dir < 0.0

	var w_down := Input.is_physical_key_pressed(KEY_W)
	var jump_pressed := Input.is_action_just_pressed("ui_accept") or (w_down and not _w_was_down)
	_w_was_down = w_down

	if jump_pressed and is_on_floor():
		velocity.y = JUMP_VELOCITY

	move_and_slide()

	if is_on_floor() and absf(velocity.x) > 5.0:
		_walk_time += delta
		sprite.frame = int(_walk_time * 8.0) % 2
	else:
		_walk_time = 0.0
		sprite.frame = 0

	if global_position.y > 400.0:
		global_position = Vector2(63, 132)
		velocity = Vector2.ZERO
