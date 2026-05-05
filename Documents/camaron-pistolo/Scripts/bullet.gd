extends Area2D
## Velocidad de la bala.
@export var speed := 800
## Dirección de movimiento de la bala.
var direction := Vector2.ZERO

func _physics_process(delta):
	## Movimiento constante en la dirección asignada.
	position += direction * speed * delta
	
func _on_visible_on_screen_notifier_2d_screen_exited():
	## Elimina la bala cuando sale de pantalla.
	queue_free()
