class_name IdleState
extends MovementState


func enter(_previous_state: State) -> void:
	entity.velocity.x = 0.0


func physics_update(delta: float) -> void:
	entity.velocity.y += get_gravity() * delta

	@warning_ignore("return_value_discarded")
	entity.move_and_slide()

	if not entity.is_on_floor():
		machine.change_state(&"fall")
		return

	if move_component.wants_dash():
		machine.change_state(&"dash")
		return

	if move_component.wants_jump() and entity.is_on_floor():
		machine.change_state(&"jump")
		return
	
	if not is_zero_approx(move_component.get_movement_direction()) and entity.is_on_floor():
		machine.change_state(&"walk")
