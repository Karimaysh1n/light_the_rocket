extends CharacterBody2D

@onready var alien_one_animation = $AnimatedSprite2D

var SPEED = 100
const LEFT_LIMIT = 144.84
const RIGHT_LIMIT = 284.81
var moving_right = true
@onready var my_player = $"../../../main_player"
@onready var shoote = $"../StaticBody2D"
@onready var shoot_shape = $StaticBody2D/CollisionShape2D
func _physics_process(delta: float) -> void:

	
	# تحديد الاتجاه
	if moving_right:
		velocity.x = SPEED
		alien_one_animation.flip_h = false
	else:
		velocity.x = -SPEED
		alien_one_animation.flip_h = true

	# تشغيل الأنميشن
	alien_one_animation.play("alien_one_walk")

	# إذا وصل للحدود يغير الاتجاه
	if position.x >= RIGHT_LIMIT:
		moving_right = false
	elif position.x <= LEFT_LIMIT:
		moving_right = true
		
	if my_player.is_on_alien_one_area == true:
		SPEED = 175
		alien_one_animation.play("attack_animation")
	else:
		SPEED = 100
		alien_one_animation.play("alien_one_walk")

	move_and_slide()
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.is_in_group("Player"):
		get_tree().reload_current_scene()
