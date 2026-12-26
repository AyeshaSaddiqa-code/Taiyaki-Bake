extends Control
var current_step=1

@onready var step_label= $StepLabel
@onready var status_label= $MouldStatusLabel

@onready var pour_button= $PourBatterButton
@onready var filling_button= $AddFillingButton
@onready var cover_button= $CoverBatterButton
@onready var finish_button= $FinishButton

@onready var anko_button= $AnkoButton
@onready var chocolate_button= $ChocolateButton
@onready var strawberry_button= $StrawberryButton

@onready var batter= $EBatter

@onready var batter_blob_b= $BatterBlobBase
@onready var batter_blob_t= $BatterBlobTop
@onready var chocolate_blob= $ChocolateBlob
@onready var strawberry_blob= $StrawberryBlob
@onready var anko_blob= $AnkoBlob

@onready var pointer= $Pointer

func _filling():
	if GameData.selected_filling== "Anko":
		filling_button=anko_button
	elif GameData.selected_filling== "Chocolate":
		filling_button=chocolate_button
	elif GameData.selected_filling== "Strawberry":
		filling_button=strawberry_button
	filling_button.visible=true	

func _ready():	
	_filling()
	filling_button.disabled=true
	cover_button.disabled=true
	cover_button.visible=false
	finish_button.disabled=true
	pour_button.pressed.connect(_on_pour_batter_pressed)
	filling_button.pressed.connect(_on_add_filling_pressed)
	cover_button.pressed.connect(_on_cover_batter_pressed)
	finish_button.pressed.connect(_on_finish_button_pressed)

func _on_pour_batter_pressed():
	if current_step==1:
		batter_blob_b.visible=true
		current_step=2
		step_label.text= "Step 2: Add the filling"
		status_label.text= "Batter poured into the mould"
		pour_button.disabled=true
		filling_button.disabled=false
		pointer.position= Vector2(410.0,350.0)
	
func _on_add_filling_pressed():
	if current_step==2:
		current_step=3
		step_label.text= "Step 3: Cover with batter"	
		status_label.text= "Filling added successfully"
		filling_button.disabled=true
		cover_button.disabled=false
		cover_button.visible=true
		if GameData.selected_filling== "Anko":
			anko_blob.visible=true
		elif GameData.selected_filling== "Chocolate":
			chocolate_blob.visible=true
		elif GameData.selected_filling== "Strawberry":
			strawberry_blob.visible=true
		pointer.position= Vector2(940.0,330.0)	

func _on_cover_batter_pressed():
	batter_blob_t.visible=true
	if current_step==3:
		current_step=4
		step_label.text= "Step 4: Ready to cook!"
		status_label.text="Your taiyaki mould is fully prepared"
		cover_button.disabled=true
		finish_button.disabled=false
		batter.visible=false
		pointer.position= Vector2(720.0,600.0)

func _on_finish_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/CookingStation.tscn")
