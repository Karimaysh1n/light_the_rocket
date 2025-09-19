# Projectile.gd
extends Area2D

@export var speed: float = 400.0
var velocity: Vector2 = Vector2.ZERO
@export var life_time: float = 5.0 # ثواني قبل الحذف تلقائياً

func _ready():
	# حذف تلقائي بعد life_time ثانية (بديلاً عن VisibilityNotifier)
	if life_time > 0:
		await get_tree().create_timer(life_time).timeout
		if self.is_inside_tree():
			queue_free()

func _physics_process(delta):
	position += velocity * delta

# تصادم مع الأجسام
func _on_body_entered(body):
	# تعامل مع إصابة اللاعب أو الجدار
	if body.is_in_group("Player"):
		# نفترض أن اللاعب لديه دالة take_damage
		if body.has_method("take_damage"):
			body.take_damage(1)
		queue_free()
	else:
		# إذا ضرب أي شيء آخر يمكن حذف الطلقة
		# أو تحقق من خصائص أخرى بحسب الحاجة
		pass
