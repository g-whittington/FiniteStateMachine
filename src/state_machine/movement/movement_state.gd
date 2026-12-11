class_name MovementState
extends State


const GRAVITY: float = 980.0

var entity: CharacterBody2D
var move_component: MoveComponent
var stats: MovementStats


func get_gravity() -> float:
	return GRAVITY