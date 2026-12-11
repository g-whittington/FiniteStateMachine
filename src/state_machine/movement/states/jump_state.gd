class_name JumpState
extends MovementState


func enter(_previous_state: State) -> void:
	entity.velocity.y = stats.jump_velocity


func physics_update(delta: float) -> void:
	entity.velocity.y += get_gravity() * delta
	entity.velocity.x = move_component.get_movement_direction() * stats.air_speed

	@warning_ignore("return_value_discarded")
	entity.move_and_slide()

	if not entity.is_on_floor() and entity.velocity.y >= 0:
		machine.change_state(&"fall")
		return

	if entity.is_on_floor() and entity.velocity.y >= 0.0:
		if is_zero_approx(move_component.get_movement_direction()):
			machine.change_state(&"idle")
		else:
			machine.change_state(&"walk")