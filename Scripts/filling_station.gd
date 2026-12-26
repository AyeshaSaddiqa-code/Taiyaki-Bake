extends Control
var selected_filling= " "

@onready var anko_button= $AnkoButton
@onready var chocolate_button= $ChocolateButton
@onready var strawberry_button= $StrawberryButton

@onready var filling_label= $FillingLabel
@onready var status_label= $StatusLabel
@onready var continue_button= $ContinueButton
@onready var instructions= $Instructions

func _ready(): 
	continue_button.disabled= true
	anko_button.pressed.connect(_on_filling_selected.bind("Anko"))
	chocolate_button.pressed.connect(_on_filling_selected.bind("Chocolate"))
	strawberry_button.pressed.connect(_on_filling_selected.bind("Strawberry"))
	instructions.text= "Customer requested: " + GameData.customer_order

func _on_filling_selected(filling: String):
	
	if selected_filling == filling:
		selected_filling = ""
	else:
		selected_filling = filling

	GameData.selected_filling = selected_filling
	_update_filling()


func _update_filling():
	if selected_filling == "":
		status_label.text = "Choose a filling"
		filling_label.text = "Filling: None"
		continue_button.disabled = true
		return

	if selected_filling == GameData.customer_order:
		status_label.text = "Perfect! That's exactly what the customer ordered!"
	else:
		status_label.text = "OOPS! That's not what the customer ordered!"

	filling_label.text = "Filling: " + selected_filling
	continue_button.disabled = false
	
	
	
func _on_continue_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/MouldStation.tscn")
	
