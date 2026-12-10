class_name StateMachine
extends Node


@export var initial_state: State

var current_state: State
var _states: Dictionary[StringName, State] = {}


func _ready() -> void:
	for child: Node in get_children():
		if child is State:
			_register_state(child as State)

	if initial_state:
		change_state(StringName(initial_state.name.to_lower()))
	else:
		push_warning("StateMachine: No initial_state assigned.")


func _register_state(state: State) -> void:
	state.machine = self
	_states[StringName(state.name.to_lower())] = state


func change_state(new_state_name: StringName) -> void:
	var key: StringName = StringName(new_state_name.to_lower())
	var next_state: State = _states.get(key)

	if not next_state:
		push_warning("StateMachine: State '%s' not found." % new_state_name)
		return
	
	if next_state == current_state or not next_state.can_enter():
		return
	
	var previous_state: State = current_state
	if current_state:
		current_state.exit()
	
	current_state = next_state
	current_state.enter(previous_state)

func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)


func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)


func _unhandled_input(event: InputEvent) -> void:
	if current_state:
		current_state.handle_input(event)
