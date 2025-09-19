extends Node2D

@export var obstacle_scene: PackedScene
@export var spawn_time: float = 2.0 # كل كم ثانية يولّد عقبة
var timer: float = 0.0

func _process(delta):
	timer += delta
	if timer >= spawn_time:
		spawn_obstacle()
		timer = 0

func spawn_obstacle():
	var obstacle = obstacle_scene.instantiate()
	# تحدد مكان توليد العقبة (مثلاً قدام اللاعب)
	obstacle.position = Vector2(800, randf_range(200, 400))
	add_child(obstacle)
