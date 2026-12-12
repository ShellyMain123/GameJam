extends Area2D

@onready var eyeScene: Area2D = $"."
@onready var eye: AnimatedSprite2D = $AnimatedSprite2D

var state = 1

func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if event.is_action_pressed("Interact") and state==1:
		eye.play("close")
		MainGame.aggro -= 5
		state=0
		print(MainGame.aggro)


func _on_area_entered(area: Area2D) -> void:
	eyeScene.global_position = Vector2(randi_range(200,1000),randi_range(50,600))
