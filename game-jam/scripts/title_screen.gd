extends Node2D

@onready var loading: Node2D = $Loading
@onready var play_button: Area2D = $PlayButton
@onready var exit_button: Area2D = $ExitButton
@onready var timer: Timer = $Timer


func _on_play_button_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact"):
		loading.visible = true
		play_button.queue_free()
		exit_button.queue_free()
		timer.start()


func _on_exit_button_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact"):
		get_tree().quit()


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/MainGame.tscn")
