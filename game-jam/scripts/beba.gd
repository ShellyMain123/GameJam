extends Node2D
@onready var masina: AnimatedSprite2D = $masina
@onready var piano: AnimatedSprite2D = $masina/piano

@export var melody=["c","d","e","f","g"]
var try=[]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if(MainGame.sound>50):
		masina.play("wake")
		try.clear()




func _on_cis_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if(event.is_action_pressed("Interact")):
		piano.play("cis")
		
func correct()->void:
	masina.play("sleep")
	
func input(key) -> void:
	try.append(key)
	if(try.size()>=5):
		if(try==melody):
			correct()
		try.clear()
