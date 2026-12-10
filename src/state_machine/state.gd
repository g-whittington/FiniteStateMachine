class_name State
extends Node


var machine: StateMachine


func can_enter() -> bool:
	return true


func enter(_previous_state: State) -> void:
	pass


func exit() -> void:
	pass


func update(_delta: float) -> void:
	pass


func physics_update(_delta: float) -> void:
	pass


func handle_input(_event: InputEvent) -> void:
	pass