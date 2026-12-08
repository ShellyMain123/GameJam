extends Node2D

@onready var timer: Timer = $Timer

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var rstbtn: AnimatedSprite2D = $Reset/AnimatedSprite2D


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
		timer.start()


func _on_animated_sprite_2d_animation_finished() -> void:
	if state==0:
		print("fixed")
		state=1
		animated_sprite.play("running")
