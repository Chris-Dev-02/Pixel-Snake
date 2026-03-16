extends Control
class_name ThemeUnlockPanel

# === Theme Unlock Data ===

signal unlocked(theme: Manager.Themes)

## Theme to unlock
var local_theme: Manager.Themes

## Reference to the theme selector requesting unlock
var unlock_theme_selector: ThemeSelector

## Cost of unlocking the theme
var unlock_price: int

# === UI Nodes ===

@onready var unlock_panel: Control = $UnlockPanel
@onready var unlock_error_panel: Control = $UnlockErrorPanel
@onready var unlock_successful_panel: Control = $UnlockSuccessfulPanel
@onready var sprite_theme: TextureRect = $UnlockPanel/SkinTexture
@onready var main_panel_label: Label = $UnlockPanel/Label

# === Lifecycle ===

func _ready() -> void:
	pass  # Placeholder

func _process(_delta: float) -> void:
	pass  # Not needed currently

# === Public Methods ===

## Called by ThemeSelector to configure unlock UI with proper data
func set_unlock_data(theme_selector: ThemeSelector, external_theme: Manager.Themes, theme_cost: int) -> void:
	show_main_panel()

	local_theme = external_theme
	unlock_theme_selector = theme_selector
	unlock_price = theme_cost

	update_cost_label()
	sprite_theme.set_local_theme(local_theme)
	sprite_theme.select_texture_fragment()

# === Button Callbacks ===

func _on_button_close_pressed() -> void:
	hide_panel()
	reset_cost_label_placeholder()
	Manager.sound_manager.play_click()

func _on_button_accept_unlock_pressed() -> void:
	print("Available points: " + str(Manager.total_points))
	Manager.sound_manager.play_click()
	if Manager.total_points >= unlock_price:
		# Unlock theme
		Manager.themes_unlocked.push_front(local_theme)
		show_successful_panel()
		print("Unlocked themes: " + str(Manager.themes_unlocked))
		unlocked.emit(local_theme)
	else:
		show_error_panel()

# === UI Logic ===

## Replaces placeholder in label with actual cost
func update_cost_label() -> void:
	main_panel_label.text = main_panel_label.text.replace("{amount}", str(unlock_price))

## Restores label to placeholder format
func reset_cost_label_placeholder() -> void:
	main_panel_label.text = main_panel_label.text.replace(str(unlock_price), "{amount}")

## Shows main unlock panel
func show_main_panel() -> void:
	unlock_successful_panel.visible = false
	unlock_error_panel.visible = false
	unlock_panel.visible = true

## Shows error panel (not enough points)
func show_error_panel() -> void:
	unlock_panel.visible = false
	unlock_successful_panel.visible = false
	unlock_error_panel.visible = true

## Shows confirmation panel (theme unlocked)
func show_successful_panel() -> void:
	unlock_panel.visible = false
	unlock_error_panel.visible = false
	unlock_successful_panel.visible = true

## Makes the entire node visible
func show_panel() -> void:
	visible = true

## Hides the entire node
func hide_panel() -> void:
	visible = false

