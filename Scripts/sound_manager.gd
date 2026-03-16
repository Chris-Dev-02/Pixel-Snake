extends Node
class_name SoundManager

@onready var bite = $AudioStreamPlayerBite
@onready var click = $AudioStreamPlayerClick
@onready var coin = $AudioStreamPlayerCoin
@onready var game_over = $AudioStreamPlayerGameOver

func _ready():
	Manager.sound_manager = self
	print(str(Manager.sound_manager))

func play_bite():#stream_path):
	#bite.stream = preload(stream_path)
	bite.play()

func play_click():#stream_path):
	#click.stream = preload(stream_path)
	click.play()

func play_coin():#tream_path):
	#coin.stream = preload(stream_path)
	coin.play()

func play_game_over():
	game_over.play()
