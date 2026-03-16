extends Node

# === Signals ===

## Emitted when the game ends.
signal game_over_signal

## Emitted when the game starts, with a selected difficulty.
signal start_game_signal(difficulty: Difficulty)

# === Enums ===

## Available snake themes.
enum Themes {
	GREEN_SNAKE,
	ORANGE_SNAKE,
	PURPLE_SNAKE,
	BLUE_SNAKE,
	GREY_SNAKE,
	TEAL_SNAKE,
	LIGHT_BLUE_SNAKE,
	RED_SNAKE,
	PINK_SNAKE,
	YELLOW_SNAKE,
	OLIVE_GREEN_SNAKE,
	BLACK_SNAKE
}

## Difficulty levels for gameplay.
enum Difficulty {
	NONE,
	EASY,
	MEDIUM,
	HARD
}

## States of the game's overall flow.
enum GameState {
	NONE,
	MAIN_MENU,
	GAME,
	GAME_OVER,
	AD,
	RESTART
}

# === Game Data ===

## Unlocked snake themes.
var themes_unlocked: Array[Themes] = [
	Themes.GREEN_SNAKE,
	Themes.ORANGE_SNAKE
]

## Current game state.
var current_state: GameState = GameState.MAIN_MENU

## Currently selected theme.
var current_theme: Themes = Themes.GREEN_SNAKE

## Current game difficulty.
var current_difficulty: Difficulty = Difficulty.EASY

# === Runtime Player Stats ===

## In-game timer in seconds.
var time: float = 0.0

## Current snake length.
var length: int = 0

## Points accumulated in the current run.
var points: int = 0

# === Persistent Player Stats ===

## Highest survival time recorded.
var max_time: float = 0.0

## Longest snake length achieved.
var max_length: int = 0

## Total points accumulated over all games.
var total_points: int = 20

# === Game Resource ===

## Game resource (for saving/loading state).
@onready var game: Resource = Game.new()

var sound_manager: SoundManager

# === Lifecycle Methods ===

func _ready() -> void:
	# Called when the node enters the scene tree.
	pass

func _process(_delta: float) -> void:
	# Called every frame.
	pass

# === Game Flow Control ===

## Reloads the current scene.
func reload_game_level() -> void:
	get_tree().reload_current_scene()

## Starts the game with the specified difficulty.
func start_game_level(difficulty: Difficulty) -> void:
	set_current_game_state(GameState.GAME)
	emit_start_game_signal(difficulty)
	reset_runtime_properties()

## Sets the game as over and processes post-game actions.
func set_game_over() -> void:
	set_current_game_state(GameState.GAME_OVER)
	emit_game_over_signal()
	total_points += points
	sound_manager.play_game_over()

# === Signal Emitters ===

## Emits the game over signal.
func emit_game_over_signal() -> void:
	game_over_signal.emit()

## Emits the start game signal with the given difficulty.
func emit_start_game_signal(difficulty: Difficulty) -> void:
	start_game_signal.emit(difficulty)

# === Utility Methods ===

## Changes the current game state.
func set_current_game_state(new_state: GameState) -> void:
	current_state = new_state

## Resets runtime properties for a new game run.
func reset_runtime_properties() -> void:
	length = 0
	time = 0.0
	points = 0

# === Save/Load ===

## Saves the current game resource to disk.
func save_game() -> void:
	var result := ResourceSaver.save(game, "res://Game.tres")
	if result != OK:
		push_error("Failed to save game data!")

## Loads the game resource from disk.
func load_game() -> void:
	var loaded_resource := ResourceLoader.load("res://Game.tres")
	if loaded_resource and loaded_resource is Resource:
		game = loaded_resource
	else:
		push_error("Failed to load game data!")
