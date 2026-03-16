extends Node2D
class_name GeneralSpawner

# === Exported Settings ===

## Size of each grid cell in pixels.
@export var grid_size: int = 32

## List of spawnable object configurations.
@export var spawnables_config: Array[SpawnableConfig] = []

# === Runtime State ===

## Size of the screen for calculating grid bounds.
var screen_size: Vector2

## Positions currently occupied by objects (used to avoid overlapping).
var occupied_positions: Dictionary = {}

## Reference to the snake's body (updated externally).
var snake_body_ref: Array[Node2D] = []

## Stores spawnable data by ID.
var spawnables: Dictionary = {}

## Tracks how many instances of each spawnable are currently active.
var instance_counts: Dictionary = {}

var half_grid_size : int

# === Lifecycle ===

func _ready() -> void:
	half_grid_size = grid_size / 2
	screen_size = get_viewport_rect().size
	Manager.start_game_signal.connect(_on_start_game)

func _on_start_game(difficulty: int) -> void:
	_register_all_spawnables()

# === Spawnable Management ===

## Registers all spawnable objects and sets up their timers.
func _register_all_spawnables() -> void:
	for config in spawnables_config:
		if config == null or config.scene == null:
			push_warning("Spawnable '" + str(config) + "' has no assigned scene.")
			continue

		var difficulty := Manager.current_difficulty
		var timer := Timer.new()
		timer.wait_time = config.get_spawn_time(difficulty)
		timer.one_shot = false
		timer.autostart = true
		timer.timeout.connect(func(): _spawn_object(config.id))
		add_child(timer)

		spawnables[config.id] = {
			"scene": config.scene,
			"config": config,
			"timer": timer,
			"max_instances": config.get_max_instances(difficulty)
		}

		instance_counts[config.id] = 0

## Spawns an instance of the given spawnable ID.
func _spawn_object(id: String) -> void:
	if not spawnables.has(id):
		return

	var data: Dictionary = spawnables[id]
	var config: SpawnableConfig = data["config"]
	var max: int = data["max_instances"]
	var current: int = instance_counts.get(id, 0)

	if current >= max:
		return

	var scene: PackedScene = data["scene"]
	var valid_positions: Array[Vector2] = get_all_valid_grid_positions()

	if valid_positions.is_empty():
		return

	var pos: Vector2 = valid_positions.pick_random()
	var instance: Node2D = scene.instantiate()
	instance.position = pos
	occupied_positions[pos] = true

	# Connect to despawn signal if available
	if instance.has_signal("despawned"):
		instance.connect("despawned", Callable(self, "_on_object_despawned").bind(id, pos))
	else:
		instance.name = id + "_instance"

	add_child(instance)
	instance_counts[id] += 1

	# Auto-despawn if configured
	var despawn_time: float = config.get_despawn_time(Manager.current_difficulty)
	if despawn_time > 0.0:
		var despawn_timer := Timer.new()
		despawn_timer.one_shot = true
		despawn_timer.wait_time = despawn_time
		despawn_timer.timeout.connect(func():
			if is_instance_valid(instance):
				instance.queue_free()
		)
		instance.add_child(despawn_timer)
		despawn_timer.start()

## Handles cleanup when a spawnable despawns.
func _on_object_despawned(id: String, pos: Vector2) -> void:
	instance_counts[id] = max(instance_counts.get(id, 1) - 1, 0)
	occupied_positions.erase(pos)

# === Snake Integration ===

## Updates the reference to the snake's body segments.
func update_snake_body(body_array: Array[Node2D]) -> void:
	snake_body_ref = body_array

# === Grid Logic ===

## Returns a list of valid positions for spawning new objects.
func get_all_valid_grid_positions() -> Array[Vector2]:
	var valid_positions: Array[Vector2] = []
	var cols: int = int(screen_size.x / grid_size)
	var rows: int = int(screen_size.y / grid_size)

	var head_pos: Vector2 = snake_body_ref[0].position if snake_body_ref.size() > 0 else Vector2.ZERO
	var next_dir: Vector2 = get_snake_direction()
	var next_pos: Vector2 = head_pos + next_dir * grid_size

	for x in range(cols):
		for y in range(rows):
			# 🔸 Compensación centrada de 16 px (grid_size / 2)
			var pos: Vector2 = Vector2(x * grid_size, y * grid_size) + Vector2(grid_size / 2, grid_size / 2)

			if occupied_positions.has(pos):
				continue
			if is_snake_body_at(pos):
				continue
			if pos == next_pos:
				continue

			valid_positions.append(pos)

	return valid_positions

## Checks if a position is currently occupied by the snake body.
func is_snake_body_at(pos: Vector2) -> bool:
	for segment in snake_body_ref:
		if segment.position == pos:
			return true
	return false

## Gets the snake's movement direction from its parent node.
func get_snake_direction() -> Vector2:
	if get_parent().has_method("direction"):
		return get_parent().direction
	return Vector2.RIGHT

## Clears all currently tracked occupied positions.
func clear_occupied_positions() -> void:
	occupied_positions.clear()
