extends Node


signal start_game

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _start_game():
	start_game.emit()
	$Button.hide()
	$Game_Name.hide()
	$Hire_Score.hide()
	
func _end_game():
	pass

func _on_button_pressed() -> void:
	_start_game()
