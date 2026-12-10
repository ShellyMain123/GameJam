extends Node2D

@export var state:=1
var water = 100

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var water_sprite: Sprite2D = $Water

@onready var origY = water_sprite.position.y
#@onready var origH = water_sprite.texture.get_height()

func _physics_process(delta: float) -> void:
	if (water >= 30):
		water -= delta * 5
		var s = water / 100.0
		water_sprite.scale.y = s
		water_sprite.position.y = origY + (80*(1-s))/2.0
	elif(state==1):
		waterDepleted()

func waterDepleted() -> void:
	print("No water")
	state=0
	animated_sprite.play("broken")
	
func waterFilled() -> void:
	print("Filled water")
	state=1
	animated_sprite.play("idle")
