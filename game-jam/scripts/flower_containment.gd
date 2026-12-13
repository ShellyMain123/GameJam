extends Node2D

var animState = 0
var makingSound := false
var efficiencyDebuff := 0
@export var effDbf = 30
@export var loudness = 50

@onready var glass_breaking: AudioStreamPlayer2D = $GlassBreaking
@onready var flower_sounds: AudioStreamPlayer2D = $FlowerSounds

@onready var machine: AnimatedSprite2D = $Machine
@onready var anim_timer: Timer = $animTimer
@onready var flower: AnimatedSprite2D = $Flower
@onready var eyes: Node2D = $Eyes
@onready var eye_despawn: Timer = $eyeDespawn

const EYE = preload("uid://l7lu0ncqhjsl")

func _physics_process(_delta: float) -> void:
	if MainGame.aggro >= 100 and animState==0:
		machine.play("crack1")
		anim_timer.start()
		animState=1
		MainGame.aggroActive=0
	elif MainGame.aggro==0 and animState>0:
		eye_despawn.start()
		flower.scale = Vector2(1,1)
		flower.play("closing")
		animState=0
		MainGame.aggroActive = 1
		if makingSound==true:
			makingSound=false
			efficiencyDebuff = 0
			MainGame.sound -= loudness




func _on_machine_animation_finished() -> void:
	if animState==1:
		eye_despawn.start()
	elif animState==2:
		glass_breaking.play()
		flower.visible = true
		flower.play("awaking")
		animState=3



func _on_anim_timer_timeout() -> void:
	anim_timer.stop()
	animState=2
	machine.play("crack2")


func _on_flower_animation_finished() -> void:
	if animState==3:
		flower.play("idle")
		flower.scale = Vector2(1.6,1.6)
		if MainGame.aggro > 100:
			MainGame.aggro = 100
		spawnEyes(20)
	elif animState==0:
		flower.visible = false

func spawnEyes(num) -> void:
	if MainGame.aggro > 100:
		MainGame.aggro = 100
	makingSound = true
	efficiencyDebuff = 1
	flower_sounds.play()
	MainGame.sound += loudness
	for n in num:
		var eye = EYE.instantiate()
		eye.global_position = Vector2(randi_range(200,1000),randi_range(50,600))
		eye.scale = Vector2(1,1)
		add_child(eye)
		eye.reparent(eyes)


func _on_eye_despawn_timeout() -> void:
	eye_despawn.stop()
	flower_sounds.stop()
	for n in eyes.get_children():
		n.queue_free()
	machine.play("idle")



func _on_flower_sounds_finished() -> void:
	if animState==4:
		flower_sounds.play()
