class_name FallState
extends MovementState


func physics_update(delta: float) -> void:
	entity.velocity.y += get_gravity() * delta
	entity.velocity.x = move_component.get_movement_direction() * stats.air_speed

	@warning_ignore("return_value_discarded")
	entity.move_and_slide()

	if entity.is_on_floor() and entity.velocity.y >= 0.0:
		if is_zero_approx(move_component.get_movement_direction()):
			machine.change_state(&"idle")
		else:
			machine.change_state(&"walk")
