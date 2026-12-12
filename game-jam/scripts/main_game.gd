extends Node2D

@export var clicks:=0
@export var efficiency:=100
@export var aggro:=0
@export var aggroActive=1
@export var sound:=0
@export var energy:=0

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("Interact"):
		clicks+=1;
