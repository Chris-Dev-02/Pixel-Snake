extends Control
class_name ThemeSelector

# === Exported Variables ===

## Panel that handles the unlock UI
@export var unlock_panel: Control

## The theme this selector represents
@export var local_theme: Manager.Themes

## Number of points or tokens required to unlock this theme
@export var amount: int = 0

# === State Variables ===

## Whether the theme is already unlocked
var unlocked: bool = true

## Whether this theme is currently selected
var selected: bool = false

# === Node References ===

@onready var sprite: TextureRect = $Button/SkinTexture
@onready var modulating: TextureRect = $Button/ModulatingTexture

# === Lifecycle ===

func _ready() -> void:
	# Set the theme graphics
	sprite.set_local_theme(local_theme)
	sprite.select_texture_fragment()
	
	# Check status
	check_if_theme_is_already_unlocked()
	check_if_theme_is_already_selected()
	
	if unlock_panel:
		unlock_panel.unlocked.connect(_on_unlock_theme)
	

func _on_unlock_theme(theme: Manager.Themes):
	if(theme == local_theme):
		unlock_theme()
		select_this_theme_and_unselect_the_rest()
		print("Llamando a desbloqueo")

func _process(_delta: float) -> void:
	pass  # Not used for now

# === UI Callbacks ===

func _on_button_pressed() -> void:
	print("Hello before check: " + str(local_theme))
	Manager.sound_manager.play_click()
	if unlocked:
		print("Theme selected: " + str(local_theme))
		select_this_theme_and_unselect_the_rest()
	else:
		show_unlock_panel()

# === Theme Selection Logic ===

## Displays the unlock panel with relevant data
func show_unlock_panel() -> void:
	unlock_panel.set_unlock_data(self, local_theme, amount)
	unlock_panel.visible = true

## Sets this theme as selected and updates visuals
func select_theme() -> void:
	if not unlocked:
		return

	selected = true
	Manager.current_theme = local_theme
	modulating.modulate = Color(0, 0.5, 0.5, 0.5)

## Unselects all other themes except this one
func select_this_theme_and_unselect_the_rest() -> void:
	if not unlocked:
		return

	select_theme()

	var other_selectors = get_tree().get_nodes_in_group("ThemeSelectors")
	for node in other_selectors:
		if node != self:
			node.unselect_theme()

## Deselects this theme and resets visuals
func unselect_theme() -> void:
	if not unlocked:
		return

	selected = false
	modulating.modulate = Color(0, 0, 0, 0)

# === Lock/Unlock Handling ===

## Visually lock this theme
func lock_theme() -> void:
	modulating.modulate = Color(0, 0, 0, 0.5)
	unlocked = false

## Unlock this theme and reset visuals
func unlock_theme() -> void:
	modulating.modulate = Color(0, 0, 0, 0)
	unlocked = true

# === Validation ===

## Checks whether this theme is unlocked based on game data
func check_if_theme_is_already_unlocked() -> void:
	var index_found: int = Manager.themes_unlocked.find(local_theme)
	if index_found == -1:
		lock_theme()
	else:
		unlock_theme()

## Checks if this theme is already selected and updates state
func check_if_theme_is_already_selected() -> void:
	if Manager.current_theme == local_theme:
		select_theme()
	else:
		unselect_theme()
