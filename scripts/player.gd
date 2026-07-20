extends CharacterBody2D

@export var SPEED: int = 400
@export var hud_ref: Node
signal point

var game_started = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hud_ref.start_game.connect(_on_game_start_)
	var screen_size = get_viewport_rect().size
	$".".global_position.x = screen_size.x / 2
	$".".global_position.y = screen_size.y / 2

func _on_game_start_():
	game_started = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if game_started:
		var Input_dir = Input.get_vector("move_left","move_right","move_up","move_down")
		velocity = Input_dir * SPEED
		
		if velocity.length() > 0:
			$AnimatedSprite2D.animation = "run"
			if velocity.x < 0:
				$AnimatedSprite2D.flip_h = true
			else:
				$AnimatedSprite2D.flip_h = false
		else:
			$AnimatedSprite2D.animation = "idle"
			
		move_and_slide()
