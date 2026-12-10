class_name State
extends Node


const GRAVITY: float = 980.0

var machine: StateMachine
var entity: CharacterBody2D
var move_component: MoveComponent
var stats: MovementStats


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


func get_gravity() -> float:
	return GRAVITY