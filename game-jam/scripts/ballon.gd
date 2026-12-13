extends Node2D
@onready var masina: AnimatedSprite2D = $Area2D/masina
@onready var display: AnimatedSprite2D = $Area2D/masina/display
@onready var gumb: AnimatedSprite2D = $Area2D/masina/gumb


var puhanje:=0.0:
	set(value):
		puhanje=clampf(value,0,100)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(puhanje>=5):
		puhanje-=delta*10
	if(puhanje<14):
		masina.play("1")
		display.play("bad")
	else: if(puhanje<29):
		masina.play("2")
		display.play("bad")
	else: if(puhanje<43):
		masina.play("3")
		display.play("good")
	else: if(puhanje<57):
		masina.play("4")
		display.play("good")
	else: if(puhanje<72):
		masina.play("5")
		display.play("good")
	else: if(puhanje<86):
		masina.play("6")
		display.play("good")
	else:
		masina.play("7")
		display.play("good")
		



func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if(event.is_action_pressed("Interact")):
		print("pritisnuto")
		gumb.play("pressed")
		puhanje+=10
		print(puhanje) # Replace with function body.


func _on_gumb_animation_finished() -> void:
	gumb.play("notpressed")
