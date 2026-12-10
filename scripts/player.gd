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
		get_parent().perdre_vida()


func _on_detector_diamants_body_shape_entered(_body_rid: RID, body: Node2D, _body_shape_index: int, _local_shape_index: int) -> void:
	if body is TileMapLayer:
		var centre: Vector2i = body.local_to_map(body.to_local(global_position))
		for x in range(-1, 2):
			for y in range(-1, 2):
				var coords: Vector2i = centre + Vector2i(x, y)
				var dades: TileData = body.get_cell_tile_data(coords)
				if dades and dades.get_custom_data("es_diamant") == true:
					body.erase_cell(coords)
					get_parent().sumar_diamant()
