extends Control
class_name MainPanel

@export var select_difficulty : Control
@export var select_skin : Control
@export var exit_panel : Control

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass


func _on_play_game_button_pressed():
	visible = false
	select_difficulty.visible = true
	Manager.sound_manager.play_click()


func _on_select_skin_button_pressed():
	visible = false
	select_skin.visible = true
	Manager.sound_manager.play_click()


func _on_exit_button_pressed():
	exit_panel.visible = true
	Manager.sound_manager.play_click()
