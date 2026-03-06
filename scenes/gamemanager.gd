extends Node

var bees_killed: int = 0

signal bees_killed_updated(value: int)

func add_kill():
	bees_killed += 1
	emit_signal("bees_killed_updated", bees_killed)
