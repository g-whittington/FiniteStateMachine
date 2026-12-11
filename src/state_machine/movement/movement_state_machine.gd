class_name MovementStateMachine
extends StateMachine


@export var entity: CharacterBody2D
@export var move_component: MoveComponent
@export var stats: MovementStats


func _ready() -> void:
	if not stats:
		push_warning("MovementStateMachine: No stats assigned.")
	super._ready()


func _register_state(state: State) -> void:
	super._register_state(state)
	if state is MovementState:
		var move_state: MovementState = state
		move_state.entity = entity
		move_state.move_component = move_component
		move_state.stats = stats
	else:
		push_warning("MovementStateMachine: '%s' is not a MovementState." % state.name)