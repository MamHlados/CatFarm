# autoload/Game.gd
extends Node
signal currency_changed

var coins: int = 0

func add(n: int) -> void:
	coins += n
	currency_changed.emit()

func spend(n: int) -> bool:
	if coins < n:
		return false
	coins -= n
	currency_changed.emit()
	return true
