extends Area2D

@onready var mousePos = get_global_mouse_position()
@onready var bucket: Area2D = $"."

var equipped = 0
@onready var origPos = bucket.position

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and equipped == 0:
		equipped = 1

func _physics_process(_delta: float) -> void:
	if equipped == 1:
		mousePos = get_global_mouse_position()
		bucket.global_position = mousePos
	else:
		bucket.position = origPos
	
	if Input.is_action_just_pressed("Release"):
		equipped=0
