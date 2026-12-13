extends Node2D

@export var clicks:=0
@export var efficiency:=100
@export var aggro:=0
@export var aggroActive=1
@export var sound:=0
@export var energy:=0
@export var systemWorking=true

var ballon: Node2D
var system_block: Node2D
var cog_machine: Node2D
var plavikenjator: Node2D
var flower_containment: Node2D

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
	
	ballon = $Ballon
	system_block=$SystemBlock
	cog_machine=$CogMachine
	plavikenjator = $Plavikenjator
	flower_containment = $FlowerContainment
	
func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("Interact"):
		MainGame.clicks+=1;
	get_efficiency()
	if sound_label and energy_label and efficiency_label:
		energy_label.text = str("Energy: ",MainGame.energy)
		if MainGame.systemWorking==false:
			energy_label.text = str("Error!!!")
		sound_label.text = str("Sound: ",MainGame.sound)
		efficiency_label.text = str("Efficiency: ",MainGame.efficiency,"%")

func get_efficiency()->void:
	MainGame.efficiency = 100 - flower_containment.effDbf*flower_containment.efficiencyDebuff + ballon.puhanje - system_block.effDbf*system_block.effectivenessDebuff
