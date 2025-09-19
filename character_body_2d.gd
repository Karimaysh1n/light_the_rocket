extends CharacterBody2D

class_name main_player

@onready var anim = $AnimatedSprite2D
   # غيّر المسار حسب مكان الـ TileMapLayer عندك
@onready var light_animation = $PointLight2D2/AnimatedSprite2D2
var battery_health2 = 1000
var SPEED = 250
const JUMP_VELOCITY = -325
var score = 0
var is_on_alien_one_area = false
var limit_alien_area_one_x_on_left = 728
var limit_alien_area_one_x_on_right = 874
var limit_alien_area_one_y_on_top = 120
var limit_alien_area_one_y_on_bottom = 156 
var coins = 0
@onready var torch_heal = $TorchHealthBar
		
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.is_in_group("Player"):
		print("اللاعب لمس العملة")
		queue_free() 

func _physics_process(delta: float) -> void:
	var player_position = position
	score += 1
	battery_health2 = battery_health2 - 1
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		velocity.y = 0

	# -------- الحركة أفقياً --------
	if Input.is_action_pressed("ui_left"):
		anim.flip_h = true
		velocity.x = -SPEED
		anim.play("walk")
	elif Input.is_action_pressed("ui_right"):
		anim.flip_h = false
		velocity.x = SPEED
		anim.play("walk")
	else:
		velocity.x = 0
		anim.stop()

	# -------- القفز --------
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		anim.play("jump") # لو عندك أنيميشن للقفز
	torch_heal.value = battery_health2

	# 🔥 تحذف البطارية
	move_and_slide()
	if battery_health2 == 0:
		battery_health2 = 1000
		get_tree().reload_current_scene()	
	
	if (player_position.x >= limit_alien_area_one_x_on_left 
	and player_position.x <= limit_alien_area_one_x_on_right
	and player_position.y >= limit_alien_area_one_y_on_top 
	and player_position.y <= limit_alien_area_one_y_on_bottom):
		is_on_alien_one_area = true
	else:
		is_on_alien_one_area = false
	print(coins)
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		if collision.get_collider().is_in_group("Enemy"):
			die()
func die():
	print("Player died")
	get_tree().reload_current_scene()
# تحذف العملة من اللعبة
