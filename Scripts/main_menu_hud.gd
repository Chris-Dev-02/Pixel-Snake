extends CanvasLayer
class_name UIManager

# === UI Scene References ===
'''
@onready var main_menu: Control = $MainMenu
@onready var theme_selector: Control = $ThemeSelector
@onready var game: Control = $Game
@onready var game_over: Control = $GameOver
@onready var ad_panel: Control = $Ad
@onready var difficulty_selector: Control = $SelectDifficulty

# === Game Stats Counters ===

@onready var time_counter: Label = $Game/Stats/HBoxContainer/VBoxContainer/TimeCounter
@onready var length_counter: Label = $Game/Stats/HBoxContainer/VBoxContainer2/LenghtCounter
@onready var point_counter: Label = $Game/Stats/HBoxContainer/VBoxContainer3/PointsCounter

# === Theme Menu UI ===

@onready var coin_counter: Label = $ThemeSelector/Background/HBoxContainer/Label

# === Lifecycle ===

func _ready() -> void:
	# Connect game over signal to show Game Over panel
	Manager.game_over_signal.connect(_on_game_over)

func _process(_delta: float) -> void:
	# Update live counters on screen
	#length_counter.text = str(Manager.length)
	#time_counter.text = str(Manager.time)
	#point_counter.text = str(Manager.points)
	#coin_counter.text = str(Manager.points)
	pass

# === UI Button Callbacks ===

func _on_select_difficulty_menu_game_button_pressed() -> void:
	# Open difficulty selector from main menu
	main_menu.visible = false
	difficulty_selector.visible = true

func _on_play_game_button_pressed() -> void:
	# Start game with default difficulty
	difficulty_selector.visible = false
	game.visible = true
	Manager.start_game_level(Manager.Difficulty.NONE)

func _on_select_theme_button_pressed() -> void:
	# Open theme selector screen
	main_menu.visible = false
	theme_selector.visible = true

func _on_go_to_main_menu_button_pressed() -> void:
	# Reload current level and return to main menu
	Manager.reload_game_level()

func _on_go_to_main_menu_from_theme_selector_pressed() -> void:
	# Return to main menu from theme selector
	theme_selector.visible = false
	main_menu.visible = true

func _on_go_to_main_menu_from_difficulty_pressed() -> void:
	# Return to main menu from difficulty selector
	difficulty_selector.visible = false
	main_menu.visible = true

# === Difficulty Selection ===

func _on_button_easy_mode_pressed() -> void:
	start_game_with_difficulty(Manager.Difficulty.EASY)

func _on_button_medium_mode_pressed() -> void:
	start_game_with_difficulty(Manager.Difficulty.MEDIUM)

func _on_button_hard_mode_pressed() -> void:
	start_game_with_difficulty(Manager.Difficulty.MEDIUM)



func start_game_with_difficulty(difficulty: Manager.Difficulty) -> void:
	difficulty_selector.visible = false
	game.visible = true
	Manager.start_game_level(difficulty)

# === Game Events ===

func _on_game_over() -> void:
	# Show Game Over screen when game ends
	game.visible = false
	game_over.visible = true'''









