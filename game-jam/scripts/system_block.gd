extends Node2D

@onready var timer: Timer = $Timer

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var rstbtn: AnimatedSprite2D = $Reset/AnimatedSprite2D

var passw = []
var rebootPass = ["red","red","red","red"]

#@onready var redbtn: CollisionShape2D = $RedBtn/CollisionShape2D
#@onready var grbtn: CollisionShape2D = $GrnBtn/CollisionShape2D
#@onready var blubtn: CollisionShape2D = $BluBtn/CollisionShape2D
#@onready var ylwbtn: CollisionShape2D = $YlwBtn/CollisionShape2D


var state = 1

func _ready() -> void:
	timer.start()

func _on_timer_timeout() -> void:
	if state==1:
		animated_sprite.play("error")
		state=-1


func _on_reset_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		rstbtn.play("click")
		animated_sprite.play("reboot")
		state=0;
		timer.stop()


func _on_animated_sprite_2d_animation_finished() -> void:
	if state==0:
		state=1
		animated_sprite.play("running")
		timer.start()

func correctCode() -> void:
	animated_sprite.play("reboot")
	state=0
	timer.stop()

func inputCode(color) -> void:
	if passw.size()==4:
		passw.clear()
	else:
		passw.append(color)
	if passw == rebootPass:
			correctCode()

func _on_red_btn_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		inputCode("red")


func _on_grn_btn_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		inputCode("green")


func _on_blu_btn_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		inputCode("blue")


func _on_ylw_btn_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		inputCode("yellow")
