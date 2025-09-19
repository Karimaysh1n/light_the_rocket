extends CharacterBody2D

var SPEED = 100
var direction = 1  # 1 = يمين، -1 = يسار

# حدود الحركة
const LEFT_LIMIT = 8
const RIGHT_LIMIT = 195

func _physics_process(delta):
	# التحريك
	velocity.x = SPEED

	# إذا وصل للحد الأيسر → يتحرك يمين
	if position.x <= LEFT_LIMIT:
		SPEED = 100

	# إذا وصل للحد الأيمن → يتحرك يسار
	elif position.x >= RIGHT_LIMIT:
		SPEED = -100
		

	
	move_and_slide()
