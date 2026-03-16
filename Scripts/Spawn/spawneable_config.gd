extends Resource
class_name SpawnableConfig

@export var id: String
@export var scene: PackedScene

# Spawn Time
@export var use_spawn_times_per_difficulty: bool = false
@export var spawn_time_default: float = 5.0
@export var spawn_times: Dictionary = {}  # Clave: int (Difficulty), Valor: float

# Max Instances
@export var use_max_instances_per_difficulty: bool = false
@export var max_instances_default: int = 3
@export var max_instances: Dictionary = {}  # Clave: int, Valor: int

# Auto-despawn
@export var auto_despawn_enabled: bool = false
@export var use_despawn_times_per_difficulty: bool = false
@export var despawn_time_default: float = 10.0
@export var despawn_times: Dictionary = {}  # Clave: int, Valor: float

func get_spawn_time(difficulty: int) -> float:
	if use_spawn_times_per_difficulty and spawn_times.has(difficulty):
		return spawn_times[difficulty]
	return spawn_time_default

func get_max_instances(difficulty: int) -> int:
	if use_max_instances_per_difficulty and max_instances.has(difficulty):
		return max_instances[difficulty]
	return max_instances_default

func get_despawn_time(difficulty: int) -> float:
	if auto_despawn_enabled:
		if use_despawn_times_per_difficulty and despawn_times.has(difficulty):
			return despawn_times[difficulty]
		return despawn_time_default
	return -1.0  # Indica que no se debe despawnear automáticamente
