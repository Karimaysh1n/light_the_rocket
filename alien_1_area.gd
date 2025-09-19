extends Area2D
class_name alien_area
var is_on_my_area = false

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))
	connect("body_exited", Callable(self, "_on_body_exited"))

func _on_body_entered(body):
	if body.is_in_group("Player"): # لو اللاعب داخل مجموعة Player
		print("Player دخل المنطقة!")
		is_on_my_area = true
func _on_body_exited(body):
	if body.is_in_group("Player"):
		print("Player خرج من المنطقة!")
		is_on_my_area = false
