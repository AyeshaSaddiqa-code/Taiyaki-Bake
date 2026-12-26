extends Control
var ingredients_added=[]
@onready var flour_button= $FlourButton
@onready var milk_button= $MilkButton
@onready var egg_button= $EggButton
@onready var sugar_button= $SugarButton
@onready var mix_button= $MixButton
@onready var status_label= $StatusLabel
@onready var instructions= $Instructions
@onready var continue_button= $ContinueButton
@onready var fimage= $EFlour
@onready var mimage= $EMilk
@onready var eimage= $EEgg
@onready var simage= $ESugar
@onready var bimage= $EBatter
@onready var pointer= $Pointer

var pointer_positions= [Vector2(970.0,260.0), Vector2(850.0,350.0), Vector2(350.0,380.0), Vector2(450.0,280.0)]
var pointer_counter= 0

func _ready():
	pointer.position= pointer_positions[pointer_counter]
	status_label.text= "Ready to bake! (0/4 ingredients added)"
	flour_button.pressed.connect(_on_ingredient_pressed.bind("Flour", flour_button, fimage))
	milk_button.pressed.connect(_on_ingredient_pressed.bind("Milk", milk_button, mimage))
	egg_button.pressed.connect(_on_ingredient_pressed.bind("Egg", egg_button, eimage))
	sugar_button.pressed.connect(_on_ingredient_pressed.bind("Sugar", sugar_button, simage))
	mix_button.pressed.connect(_on_mix_pressed)
	bimage.visible=false
	fimage.visible= false
	mimage.visible= false
	eimage.visible= false
	simage.visible= false
	mix_button.disabled=true
	continue_button.visible=false	
	
func _on_ingredient_pressed(ingredient: String, button: Button, image: TextureRect):
	
	if ingredient not in ingredients_added:
		ingredients_added.append(ingredient)
		button.disabled=true
		image.visible=true
		status_label.text= "Ingredients added:" + str(ingredients_added.size()) + "/4"
		pointer_counter+=1
		if pointer_counter<pointer_positions.size():
			pointer.position= pointer_positions[pointer_counter]
		
	if ingredients_added.size()==4:
		instructions.text="All ingredients added! Now mix your batter!"
		pointer.position= Vector2(700.0,220.0) 
		mix_button.disabled=false 
	
func _on_mix_pressed():
	pointer.visible= false
	fimage.visible= false
	mimage.visible= false
	eimage.visible= false
	simage.visible= false
	bimage.visible=true
	instructions.text= "Perfect! Your taiyaki batter is ready!"
	status_label.text= "Batter successfully prepared!"
	mix_button.disabled= true
	mix_button.visible= false
	continue_button.visible=true
	continue_button.disabled= false
	pointer.position= Vector2(685.0,650.0)
	pointer.visible=true
	
func _on_continue_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/FillingStation.tscn")
	
	
