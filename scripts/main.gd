extends Node

var coin_scene = preload("res://scenes/coin.tscn")
@export var hud_ref: Node
# Called when the node enters the scene tree for the first time.
#var coin_life"score"
var score: int = 0
var game_start = false

func _ready() -> void:
	hud_ref.start_game.connect(_game_started_)

func _game_started_():
	game_start = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _add_coin():
	var new_coin = coin_scene.instantiate()
	add_child(new_coin)
	new_coin.score.connect(_on_coin_score)
	return new_coin

func _on_coin_score():
	score += 1
	$HUD/Score.text = str(score)

func _on_coin_timer_timeout() -> void:
	if game_start:
		var new_coin = _add_coin()	
		var screen_size = get_viewport().size
		
		var random_x = randf_range(15, screen_size.x)
		var random_y = randf_range(15, screen_size.y)
		
		new_coin.global_position = Vector2(random_x, random_y)
		
		if new_coin.global_position.x > screen_size.x and new_coin.global_position.x > screen_size.y:
			print(new_coin.global_position)
