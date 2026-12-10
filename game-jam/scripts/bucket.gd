extends Area2D

@onready var mousePos = get_global_mouse_position()
@onready var bucket: Area2D = $"."

var equipped = 0
@onready var origPos = bucket.position

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and equipped == 0:
		equipped == 1

func _physics_process(delta: float) -> void:
	if equipped == 1:
		mousePos = get_global_mouse_position()
		bucket.position = mousePos + Vector2(0,4)
	else:
		bucket.position = origPos
