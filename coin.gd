extends Area2D

@onready var sprite = $Sprite2D

func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	if body.is_in_group("Player"):  # تأكد أن player داخل group اسمه Player
		queue_free()  # يخلي الـ coin تختفي
