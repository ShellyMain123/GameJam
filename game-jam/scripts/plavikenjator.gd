extends Node2D
@onready var main_game: Node2D = $"."
@onready var smediefekt: Sprite2D = $smediefekt
@onready var smedapoz: Sprite2D = $smedapoz

@onready var usta: AnimatedSprite2D = $masina/usta
var temp:=0;
var ustaclosed=0;
var temp2:=0;
var temp3:=0;
var tween:Tween;
var tweenpoz:Tween;
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	smediefekt.modulate.a=0
	smedapoz.modulate.a=0
	temp=MainGame.clicks
	temp2=MainGame.clicks


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	temp=MainGame.clicks
	if temp-temp2==20:
		temp2=MainGame.clicks
		temp3=1
		usta.visible=1;
		usta.play("open");
		tween=create_tween()
		tween.tween_property(smediefekt,"modulate:a",1,2.5)
		tween.tween_property(smediefekt,"modulate:a",0,2.0)
		tweenpoz=create_tween()	
		tweenpoz.tween_property(smedapoz,"modulate:a",1,2.0)
		
	if temp-temp2 == 5 and temp3==1:
		temp3=0
		tweenpoz=create_tween()	
		tweenpoz.tween_property(smedapoz,"modulate:a",0,2.0)
		tweenpoz.finished.connect(_on_tweenpoz_finished)
		
	
		
		
	print(MainGame.clicks);
func _on_tweenpoz_finished()->void:
	usta.play("close")
	ustaclosed=1
	


	


 # Replace with function body.


func _on_usta_animation_finished() -> void:
	if ustaclosed==1:
		usta.visible=0
		ustaclosed=0# Replace with function body.
