extends Node2D

@export var clicks:=0
@export var efficiency:=100
@export var aggro:=0
@export var aggroActive=1
@export var sound:=0
@export var energy:=0
@export var systemWorking=true

var sound_label:Label
var energy_label:Label
var efficiency_label:Label
var is_autoload = false

func _ready() -> void:
	is_autoload = get_tree().current_scene != self
	if is_autoload:
		set_physics_process(false)
		return
	sound_label = $SoundLabel
	energy_label = $EnergyLabel
	efficiency_label = $EfficiencyLabel
	
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("Interact"):
		MainGame.clicks+=1;
		print(MainGame.sound)
		print(MainGame.clicks)
	if sound_label and energy_label and efficiency_label:
		if MainGame.systemWorking==true:
			sound_label.text = str("Sound: ",MainGame.sound)
			energy_label.text = str("Energy: ",MainGame.energy)
			efficiency_label.text = str("Efficiency: ",MainGame.efficiency,"%")
		else:
			sound_label.text = str("Error!!!")
			energy_label.text = str("Error!!!")
			efficiency_label.text = str("Error!!!")
