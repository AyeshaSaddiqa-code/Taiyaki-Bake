extends Control
var current_step=1

@onready var heat_on_button= $HeatOnButton
@onready var heat_off_button= $HeatOffButton
@onready var flip_button= $FlipButton
@onready var finish_button= $FinishButton

@onready var step_label= $StepLabel
@onready var status_label= $StatusLabel

@onready var pointer= $Pointer

func _ready():
	heat_off_button.disabled= true
	heat_off_button.visible= false
	flip_button.disabled= true
	finish_button.disabled= true
	heat_on_button.pressed.connect(_on_heat_on_pressed)
	heat_off_button.pressed.connect(_on_heat_off_pressed)
	flip_button.pressed.connect(_on_flip_pressed)
	finish_button.pressed.connect(_on_finish_pressed)
	
	
func _on_heat_on_pressed():
	if current_step==1:
		current_step=2
		step_label.text= "Step 2: Flip Taiyaki!"
		status_label.text="First side is done!"
		heat_on_button.disabled= true
		heat_on_button.visible= false
		flip_button.disabled= false	
		pointer.position= Vector2(800.0,350.0)

func _on_flip_pressed():
	if current_step==2:
		current_step=3
		step_label.text="Step 3: Turn off the heat!"
		status_label.text= "Both sides are cooked!"
		flip_button.disabled=true
		heat_off_button.disabled=false 
		heat_off_button.visible= true
		pointer.position= Vector2(845.0,490.0)
		
func _on_heat_off_pressed():
	if current_step==3:
		current_step=4
		step_label.text="Cooking Complete! Now click Finish!"
		status_label.text="Your taiyaki is ready!"
		heat_off_button.disabled=true
		finish_button.disabled= false		
		pointer.position= Vector2(720.0,600.0)

func _on_finish_pressed():
	if current_step==4:
		if GameData.selected_filling==GameData.customer_order:
			GameData.coins= GameData.coins + 10
		else: 
			GameData.coins= GameData.coins + 3
		
		finish_button.disabled=true
		get_tree().change_scene_to_file("res://Scenes/ResultsScreen.tscn") 
