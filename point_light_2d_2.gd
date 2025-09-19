extends PointLight2D   # أو Light2D لو كنت تستعمل Godot 4

@onready var my_player = get_parent() # عدل المسار حسب مكان اللاعب

func _process(delta: float) -> void:
	global_position = my_player.global_position
	
