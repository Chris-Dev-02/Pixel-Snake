extends Control
class_name SkinPanel


@export var main_panel : Control
@onready var coin_counter : Label = $Background/HBoxContainer/Label


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	coin_counter.text = str(Manager.total_points)


func _on_go_to_main_panel_button_pressed():
	visible = false
	main_panel.visible = true
	Manager.sound_manager.play_click()
