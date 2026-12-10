extends Node2D

const VIEWPORT_HALF_WIDTH := 175.0
const CAMERA_START_X := 171.0
const CAMERA_LOOK_AHEAD := 108.0
const CAMERA_BASE_Y := 102.0
const CAMERA_MIN_Y := 40.0
const CAMERA_VERTICAL_OFFSET := -30.0
const CAMERA_VERTICAL_SPEED := 240.0
const LEVEL_END_X := 1764.0
const VIDES_INICIALS: int = 3

var diamants: int = 0
var vides: int = VIDES_INICIALS
var total_diamants: int = 0

@onready var _player: CharacterBody2D = $Player
@onready var _camera: Camera2D = $Camera2D
@onready var _tile_map: TileMapLayer = $TileMapLayer
@onready var etiqueta_diamants: Label = $UI/ComptadorDiamants
@onready var etiqueta_vides: Label = $UI/ComptadorVides
@onready var _missatge_final: Label = $UI/MissatgeFinal

func _ready() -> void:
	total_diamants = _comptar_diamants()
	_missatge_final.hide()
	actualitzar_ui()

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

func sumar_diamant() -> void:
	diamants += 1
	actualitzar_ui()

func perdre_vida() -> void:
	vides -= 1
	actualitzar_ui()
	if vides <= 0:
		get_tree().call_deferred("reload_current_scene")

func actualitzar_ui() -> void:
	etiqueta_diamants.text = "Diamants: " + str(diamants) + "/" + str(total_diamants)
	etiqueta_vides.text = "Vides: " + str(vides) + "/" + str(VIDES_INICIALS)

func _comptar_diamants() -> int:
	var total := 0
	for coords in _tile_map.get_used_cells():
		var dades: TileData = _tile_map.get_cell_tile_data(coords)
		if dades and dades.get_custom_data("es_diamant") == true:
			total += 1
	return total

func _on_meta_body_entered(body: Node2D) -> void:
	if body != _player:
		return

	if diamants >= total_diamants:
		_missatge_final.text = "WIN!"
		_missatge_final.show()
		_player.set_physics_process(false)
	else:
		_missatge_final.text = "Et falten " + str(total_diamants - diamants) + " diamants!"
		_missatge_final.show()

func _on_meta_body_exited(body: Node2D) -> void:
	if body == _player and diamants < total_diamants:
		_missatge_final.hide()
