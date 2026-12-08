extends Node2D

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer

var state = 1

func _ready() -> void:
	timer.start()

func _on_timer_timeout() -> void:
	print("timeout")
	if state==1:
		animated_sprite.play("error")
		state=-1
	elif state==-1:
		animated_sprite.play("reboot")
		state=0
	elif state==0:
		animated_sprite.play("running")
		state=1
