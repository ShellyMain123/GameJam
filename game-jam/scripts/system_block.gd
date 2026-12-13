extends Node2D

@onready var timer: Timer = $Timer
@onready var error_sfxTimer: Timer = $ErrorSfxTimer
@onready var error_sfx: AudioStreamPlayer2D = $ErrorSfx

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var rstbtn: AnimatedSprite2D = $Reset/AnimatedSprite2D

var passw = []
@export var rebootPass = ["red","green","blue","yellow"]

var makingSound := false
var effectivenessDebuff := 0
var effDbf = 10
var loudness = 30

@onready var redbtn: AnimatedSprite2D = $RedBtn/AnimatedSprite2D
@onready var grnbtn: AnimatedSprite2D = $GrnBtn/AnimatedSprite2D
@onready var blubtn: AnimatedSprite2D = $BluBtn/AnimatedSprite2D
@onready var ylwbtn: AnimatedSprite2D = $YlwBtn/AnimatedSprite2D


@export var state:= 1

func _ready() -> void:
	timer.start()
	rebootPass = ["red","green","blue","yellow"]

func _on_timer_timeout() -> void:
	if state==1:
		animated_sprite.play("error")
		state=-1
		MainGame.aggro+=40*MainGame.aggroActive
		MainGame.sound += loudness
		makingSound = true
		MainGame.systemWorking = false
		effectivenessDebuff = 1
		error_sfxTimer.start()
		error_sfx.play()
		timer.stop()


func _on_animated_sprite_2d_animation_finished() -> void:
	if state==0:
		state=1
		animated_sprite.play("running")
		timer.wait_time = randf_range(2.0,6.0)
		timer.start()

func correctCode() -> void:
	animated_sprite.play("reboot")
	state=0
	passw.clear()
	timer.stop()
	error_sfxTimer.stop()
	MainGame.systemWorking = true
	effectivenessDebuff = 0
	if makingSound==true:
		MainGame.sound -= loudness
		makingSound=false

func inputCode(color) -> void:
	passw.append(color)
	if passw == rebootPass:
		correctCode()
	elif passw.size()>=4:
		passw.clear()



func _on_red_btn_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		inputCode("red")
		redbtn.play("click")


func _on_grn_btn_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		inputCode("green")
		grnbtn.play("click")
		

func _on_blu_btn_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		inputCode("blue")
		blubtn.play("click")


func _on_ylw_btn_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		inputCode("yellow")
		ylwbtn.play("click")


func _on_reset_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==-1:
		rstbtn.play("click")
		passw.clear()


func _on_error_sfx_timer_timeout() -> void:
	error_sfx.play()
