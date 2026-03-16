extends TextureRect
class_name SkinTextureRect

# === Exported Properties ===

## Theme used to select a region from the texture
@export var skin_theme: Manager.Themes

## X offset of the texture region
@export var x_offset: int = 0

## Y offset of the texture region
@export var y_offset: int = 0

## Width of the sprite region
@export var width: int = 16

## Height of the sprite region (fixed typo: "hight" → "height")
@export var height: int = 16

# === Lifecycle ===

func _ready() -> void:
	# Ensure the texture is unique to avoid shared modification
	texture = texture.duplicate()

func _process(_delta: float) -> void:
	pass  # Currently unused

# === Public Methods ===

## Sets the theme locally (usually from a selector or manager)
func set_local_theme(n_theme: Manager.Themes) -> void:
	skin_theme = n_theme

## Calculates the texture region based on offsets and dimensions
func get_sprite_section() -> Rect2:
	return Rect2(x_offset, y_offset, width, height)

## Applies the correct region for the current theme
func select_texture_fragment() -> void:
	if texture:
		x_offset = width * skin_theme
		texture.region = get_sprite_section()
