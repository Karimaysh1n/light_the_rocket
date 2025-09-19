extends Area2D
@onready var the_player = $"../../../main_player"
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.is_in_group("Player"):
		the_player.coins += 1
		queue_free() # تحذف العملة من اللعبة
