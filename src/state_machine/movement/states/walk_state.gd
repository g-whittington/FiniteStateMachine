class_name WalkState
extends MovementState


func get_move_speed() -> float:
	return stats.speed


func get_move_direction() -> float:
	return move_component.get_movement_direction()


func can_jump() -> bool:
	return true


func can_dash() -> bool:
	return true


func physics_update(delta: float) -> void:
	if not entity.is_on_floor():
		machine.change_state(&"fall")
		return

	if can_dash() and move_component.wants_dash():
		machine.change_state(&"dash")
		return

	if can_jump() and move_component.wants_jump() and entity.is_on_floor():
		machine.change_state(&"jump")
		return

	var direction: float = get_move_direction()
	if is_zero_approx(direction):
		machine.change_state(&"idle")
		return
	
	entity.velocity.x = direction * get_move_speed()
	entity.velocity.y += get_gravity() * delta
	
	@warning_ignore("return_value_discarded")
	entity.move_and_slide()