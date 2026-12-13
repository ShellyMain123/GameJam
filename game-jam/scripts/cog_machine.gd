extends Node2D

@export var state:=1
var water = 100
var makingSound := false
var loudness = 30
@onready var animated_sprite: AnimatedSprite2D = $Area2D/AnimatedSprite2D
@onready var water_sprite: Sprite2D = $Area2D/Water
@onready var bucket: Area2D = $Area2D/Bucket

@onready var origY = water_sprite.position.y

func _ready() -> void:
	MainGame.sound += 10

func _physics_process(delta: float) -> void:
	if (water >= 30):
		water -= delta * 5
		var s = water / 100.0
		water_sprite.scale.y = s
		water_sprite.position.y = origY + (80*(1-s))/2.0
		MainGame.energy += 2 * MainGame.efficiency
	elif(state==1):
		waterDepleted()

func waterDepleted() -> void:
	state=0
	animated_sprite.play("broken")
	MainGame.aggro += 50*MainGame.aggroActive
	MainGame.sound += loudness
	makingSound = true

func waterFilled() -> void:
	state=1
	animated_sprite.play("idle")
	water += 30
	if water>=100:
		water = 100
	if makingSound==true:
		MainGame.sound -= loudness
		makingSound = false


func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and bucket.equipped == 1:
		waterFilled()
		bucket.bucketUsed()
