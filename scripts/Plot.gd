extends Node2D

enum State { EMPTY, GROWING, READY }

@export var grow_time: float = 5.0
@export var coins_on_harvest: int = 1

var state: State = State.EMPTY
var ready_at: float = 0.0

@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	_update_visual()

func _unhandled_input(e: InputEvent) -> void:
	if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		if get_global_mouse_position().distance_to(global_position) <= 20.0:
			if state == State.EMPTY:
				_plant()
			elif state == State.READY:
				_harvest()

func _process(_dt: float) -> void:
	if state == State.GROWING and Time.get_unix_time_from_system() >= ready_at:
		state = State.READY
		_update_visual()

func _plant() -> void:
	if state != State.EMPTY: return
	state = State.GROWING
	ready_at = Time.get_unix_time_from_system() + grow_time
	_update_visual()

func _harvest() -> void:
	if state != State.READY: return
	state = State.EMPTY
	Game.add(coins_on_harvest)
	_update_visual()

func _update_visual() -> void:
	match state:
		State.EMPTY:
			anim.speed_scale = 1.0
			_play_safe("empty")
		State.GROWING:
			if anim.sprite_frames and anim.sprite_frames.has_animation("growing"):
				var frames: int = anim.sprite_frames.get_frame_count("growing")
				var base_fps: float = 5.0 # whatever FPS you set in the editor
				anim.speed_scale = max(0.001, float(frames) / (base_fps * max(0.001, grow_time)))
				anim.play("growing")
			else:
				anim.speed_scale = 1.0
				_play_safe("empty")
		State.READY:
			anim.speed_scale = 1.0
			_play_safe("ready")

func _play_safe(name: String) -> void:
	if anim.sprite_frames and anim.sprite_frames.has_animation(name):
		anim.play(name)
