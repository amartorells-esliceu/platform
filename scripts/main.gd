extends Node2D

const VIEWPORT_HALF_WIDTH := 175.0
const CAMERA_START_X := 171.0
const CAMERA_LOOK_AHEAD := 108.0
const CAMERA_BASE_Y := 102.0
const CAMERA_MIN_Y := -240.0
const CAMERA_VERTICAL_OFFSET := -30.0
const CAMERA_VERTICAL_SPEED := 240.0
const LEVEL_END_X := 1764.0
const VIDES_INICIALS: int = 3
const TILE_CLAU := Vector2i(54, -13)

var diamants: int = 0
var vides: int = VIDES_INICIALS
var total_diamants: int = 0
var _clau_trobada := false

@onready var _player: CharacterBody2D = $Player
@onready var _camera: Camera2D = $Camera2D
@onready var _tile_map: TileMapLayer = $TileMapLayer
@onready var _area_clau: Area2D = $ClauSecreta
@onready var etiqueta_diamants: Label = $UI/ComptadorDiamants
@onready var etiqueta_vides: Label = $UI/ComptadorVides
@onready var _missatge_final: Label = $UI/MissatgeFinal
@onready var _missatge_clau: Label = $UI/MissatgeClau
@onready var _missatge_secret: Label = $UI/MissatgeSecretPendent

func _ready() -> void:
	total_diamants = _comptar_diamants()
	_missatge_final.hide()
	_missatge_clau.hide()
	_missatge_secret.hide()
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
		_missatge_secret.visible = not _clau_trobada
		_player.set_physics_process(false)
	else:
		_missatge_final.text = "Et falten " + str(total_diamants - diamants) + " diamants!"
		_missatge_final.show()
		_missatge_secret.hide()

func _on_meta_body_exited(body: Node2D) -> void:
	if body == _player and diamants < total_diamants:
		_missatge_final.hide()
		_missatge_secret.hide()

func _on_clau_body_entered(body: Node2D) -> void:
	if body != _player or _clau_trobada:
		return

	_clau_trobada = true
	_tile_map.erase_cell(TILE_CLAU)
	_area_clau.set_deferred("monitoring", false)
	_mostrar_missatge_clau()

func _mostrar_missatge_clau() -> void:
	_missatge_clau.modulate = Color(1, 1, 1, 0)
	_missatge_clau.scale = Vector2(0.85, 0.85)
	_missatge_clau.show()

	var tween := create_tween()
	tween.set_parallel(true)
	tween.tween_property(_missatge_clau, "modulate:a", 1.0, 0.25)
	tween.tween_property(_missatge_clau, "scale", Vector2.ONE, 0.35).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.set_parallel(false)
	tween.tween_interval(3.0)
	tween.tween_property(_missatge_clau, "modulate:a", 0.0, 0.5)
	tween.tween_callback(_missatge_clau.hide)
