extends Node2D

@export var clicks:=0

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("Interact"):
		clicks+=1;
		print(clicks);
