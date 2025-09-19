extends CharacterBody2D

class_name Enemy

const SPEED = 100

var direction = -1  # -1 = يسار، 1 = يمين

func _physics_process(delta: float) -> void:
	# تحريك العدو
	velocity.x = SPEED * direction
	move_and_slide()

	# لو اصطدم بجدار، يعكس الاتجاه
	if is_on_wall():
		direction *= -1
