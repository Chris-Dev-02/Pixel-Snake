extends Sprite2D
class_name SkinTexture

# === Exported Properties ===

## Theme this texture should represent
@export var skin_theme: Manager.Themes

## Texture fragment offset in the atlas (x-axis)
@export var x_offset: int = 0

## Texture fragment offset in the atlas (y-axis)
@export var y_offset: int = 0

## Width of the fragment
@export var width: int = 16

## Height of the fragment (fixed typo: "hight" → "height")
@export var height: int = 16

## Whether this texture represents a body segment
@export var body: bool = true

# === Lifecycle ===

func _ready() -> void:
	# Duplicate the original texture to avoid shared modification
	texture = texture.duplicate()
	
	# Set initial theme from Manager
	skin_theme = Manager.current_theme
	
	# Select correct fragment of the texture atlas
	select_texture_fragment()

func _process(_delta: float) -> void:
	pass  # Not used for now

# === Public Methods ===

## Sets a new local theme from external controller
func set_local_theme(n_theme: Manager.Themes) -> void:
	skin_theme = n_theme

## Selects the texture fragment from the atlas based on theme and type
func select_texture_fragment() -> void:
	if body:
		frame = skin_theme
	else:
		# Offset head frames to be after body frames
		frame = skin_theme + 12
