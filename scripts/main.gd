extends Node2D

const VIEWPORT_HALF_WIDTH := 175.0
const CAMERA_START_X := 171.0
const CAMERA_LOOK_AHEAD := 108.0
const CAMERA_BASE_Y := 102.0
const CAMERA_MIN_Y := 40.0
const CAMERA_VERTICAL_OFFSET := -30.0
const CAMERA_VERTICAL_SPEED := 240.0
const LEVEL_END_X := 1764.0

@onready var _player: CharacterBody2D = $Player
@onready var _camera: Camera2D = $Camera2D


func _process(delta: float) -> void:
	_camera.global_position.x = clampf(
		_player.global_position.x + CAMERA_LOOK_AHEAD,
		CAMERA_START_X,
		LEVEL_END_X - VIEWPORT_HALF_WIDTH
	)

	var target_y := minf(
		CAMERA_BASE_Y,
		_player.global_position.y + CAMERA_VERTICAL_OFFSET
	)
	target_y = maxf(target_y, CAMERA_MIN_Y)
	_camera.global_position.y = move_toward(
		_camera.global_position.y,
		target_y,
		CAMERA_VERTICAL_SPEED * delta
	)
