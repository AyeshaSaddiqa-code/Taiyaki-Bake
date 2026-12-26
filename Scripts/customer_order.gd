extends Control

@onready var order_details= $OrderDetails
@onready var order_instructions= $OrderInstructions
@onready var customer_1= $Customer1
@onready var customer_2= $Customer2
@onready var customer_3= $Customer3
@onready var customer_4= $Customer4
@onready var customer_5= $Customer5
@onready var customer_6= $Customer6
@onready var possible_customers= [customer_1, customer_2, customer_3, customer_4, customer_5, customer_6]


var possible_fillings= ["Anko","Chocolate","Strawberry"]


func _ready():
	GameData.customer_order= possible_fillings.pick_random()
	GameData.customer= possible_customers.pick_random()
	GameData.customer.visible=true 
	order_details.text="1 x " + GameData.customer_order + " Taiyaki"
	order_instructions.text= "Prepare a delicious " + GameData.customer_order + "-filled taiyaki"
	
func _on_start_baking_button_pressed():
	get_tree().change_scene_to_file("res://Scenes/BatterStation.tscn")
