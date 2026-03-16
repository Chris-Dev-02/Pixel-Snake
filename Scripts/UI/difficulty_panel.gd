extends Control
class_name DifficultyPanel

@export var main_panel : Control
@export var game_ui : Control

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass


func _on_easy_mode_button_pressed():
	start_game_with_difficulty(Manager.Difficulty.EASY)
	Manager.sound_manager.play_click()


func _on_medium_mode_button_pressed():
	start_game_with_difficulty(Manager.Difficulty.MEDIUM)
	Manager.sound_manager.play_click()


func _on_hard_mode_button_pressed():
	start_game_with_difficulty(Manager.Difficulty.HARD)
	Manager.sound_manager.play_click()


func _on_go_to_main_panel_button_pressed():
	visible = false
	main_panel.visible = true
	Manager.sound_manager.play_click()


func start_game_with_difficulty(difficulty: Manager.Difficulty) -> void:
	visible = false
	game_ui.visible = true
	Manager.start_game_level(difficulty)
