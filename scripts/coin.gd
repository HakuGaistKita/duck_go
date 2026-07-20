extends Area2D

# Called when the node enters the scene tree for the first time.
signal score
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	pass

func _on_body_entered(body: Node2D) -> void:
	queue_free()
	score.emit()

func _on_child_entered_tree(node: Node) -> void:
	$Timer.start()

func _on_timer_timeout() -> void:
	if $".":
		queue_free()
