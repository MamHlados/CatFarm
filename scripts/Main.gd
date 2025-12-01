extends Node2D

@onready var coins_label: Label = $CanvasLayer/CoinsLabel

func _ready() -> void:
	# update immediately
	_update_coins()
	# react to coin changes
	Game.currency_changed.connect(_update_coins)

func _update_coins() -> void:
	coins_label.text = "Coins: %d" % Game.coins
