extends CharacterBody2D

@export var speed: float = 140.0
var last_direcao := Vector2.DOWN

@onready var corpo: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	
	var direcao = Input.get_vector("left","right","up","down")
	velocity = direcao * speed
	move_and_slide()

	if velocity != Vector2.ZERO:
		last_direcao = direcao
		corpo.play("run_"+_lado(last_direcao))
	else:
		corpo.play("parado_"+_lado(last_direcao))
		
func _lado(v: Vector2) -> String:
	if abs(v.x) > abs(v.y):
		return "right" if v.x > 0 else "left"
	return "down" if v.y > 0 else "up"	
		
		
