extends Control

var selected_ingredients= []
var selected_fillings= []


@onready var flour_button= $BatterSection/FlourButton
@onready var milk_button= $BatterSection/MilkButton
@onready var egg_button= $BatterSection/EggButton
@onready var sugar_button= $BatterSection/SugarButton
@onready var salt_button= $BatterSection/SaltButton
@onready var selected_ingredient_label= $BatterSection/SelectedIngredientLabel
@onready var mix_batter_button= $BatterSection/MixBatterButton
@onready var status_label= $StatusLabel
@onready var continue_button= $ContinueButton
@onready var chocolate_button= $FillingSection/ChocolateButton
@onready var strawberry_button= $FillingSection/StrawberryButton
@onready var anko_button= $FillingSection/AnkoButton
@onready var custard_button= $FillingSection/CustardButton
@onready var matcha_button= $FillingSection/MatchaButton
@onready var cheese_button= $FillingSection/CheeseButton

@onready var batter_section= $BatterSection
@onready var filling_section= $FillingSection

func _ready():
	flour_button.pressed.connect(_on_ingredient_pressed.bind("Flour", flour_button))
	milk_button.pressed.connect(_on_ingredient_pressed.bind("Milk", milk_button))
	egg_button.pressed.connect(_on_ingredient_pressed.bind("Egg", egg_button))
	sugar_button.pressed.connect(_on_ingredient_pressed.bind("Sugar", sugar_button))
	salt_button.pressed.connect(_on_ingredient_pressed.bind("Salt", salt_button))
	
	chocolate_button.pressed.connect(_on_filling_pressed.bind(chocolate_button))	
	strawberry_button.pressed.connect(_on_filling_pressed.bind(strawberry_button))
	anko_button.pressed.connect(_on_filling_pressed.bind(anko_button))
	custard_button.pressed.connect(_on_filling_pressed.bind(custard_button))
	matcha_button.pressed.connect(_on_filling_pressed.bind(matcha_button))
	cheese_button.pressed.connect(_on_filling_pressed.bind(cheese_button))
	
	continue_button.pressed.connect(_on_continue_pressed)
	
	mix_batter_button.pressed.connect(_on_mix_pressed)
	mix_batter_button.disabled=true
	continue_button.disabled= true
	
	batter_section.visible= true
	filling_section.visible= false
	
	
	
func _on_ingredient_pressed(ingredient,button):
	if selected_ingredients.has(ingredient):
		selected_ingredients.erase(ingredient)
		button.text= ingredient
	else:
		selected_ingredients.append(ingredient)
		button.text= "✓" + ingredient
	
	update_ingredient_label()
	mix_batter_button.disabled= selected_ingredients.size() < 4

func update_ingredient_label():
	if selected_ingredients.is_empty():
		selected_ingredient_label.text= "Selected Ingredients: None"
	else: 
		selected_ingredient_label.text= "Selected Ingredients: " + ", " .join(selected_ingredients)
		
func _on_mix_pressed():
	status_label.text= "Batter of your choice is successfully prepared"
	mix_batter_button.disabled=true
	continue_button.disabled=false

func _on_filling_pressed(button):
	var filling = button.text.replace("✓ ", "")

	if selected_fillings.has(filling):
		selected_fillings.clear()
	else:
		selected_fillings.clear()
		selected_fillings.append(filling)

	for filling_button in [
		chocolate_button,
		strawberry_button,
		anko_button,
		custard_button,
		matcha_button,
		cheese_button
	]:
		filling_button.disabled = not selected_fillings.is_empty()
		filling_button.text = filling_button.text.replace("✓ ", "")

	if not selected_fillings.is_empty():
		button.disabled = false
		button.text = "✓ " + filling
	
func _on_continue_pressed():
	batter_section.visible= false
	filling_section.visible= true
	status_label.text= ""
	continue_button.disabled= true
