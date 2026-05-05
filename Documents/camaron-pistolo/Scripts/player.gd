extends CharacterBody2D

## Velocidad de movimiento del jugador en píxeles por segundo.
@export var speed := 500
## Escena de la bala que será instanciada al disparar.
@export var bullet_scene: PackedScene

## Última dirección de movimiento válida del jugador.
var last_direction := Vector2.UP

@onready var shoot_point = $ShootPoint
@onready var sprite = $Sprite2D


func _ready():
	pass


func _physics_process(delta):
	## Obtiene input de movimiento en ejes X/Y.
	var direction = Vector2.ZERO

	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

	direction = direction.normalized()

	## Guarda la última dirección válida para disparo.
	if direction != Vector2.ZERO:
		last_direction = direction

		## Rotación del sprite y punto de disparo según dirección (ajuste por orientación del sprite).
		sprite.rotation = last_direction.angle() + deg_to_rad(90)
		shoot_point.rotation = last_direction.angle() + deg_to_rad(90)
	## Movimiento del personaje.
	velocity = direction * speed
	move_and_slide()
	## Movimiento del personaje.
	limit_to_screen()
	## Disparo al presionar input.
	if Input.is_action_just_pressed("shoot"):
		shoot()


func shoot():
	## Instancia una bala y la configura.
	var bullet = bullet_scene.instantiate()

	bullet.global_position = shoot_point.global_position
	bullet.direction = last_direction
	bullet.rotation = last_direction.angle() + deg_to_rad(90)
	## Añade la bala al contenedor principal de balas.
	get_tree().root.get_node("Main").add_bullet(bullet)

func limit_to_screen():
	## Limita el movimiento del jugador a una resolución.
	var screen_size = Vector2(get_viewport_rect().size)

	var margin = 16
	global_position.x = clamp(global_position.x, margin, 360 - margin)
	global_position.y = clamp(global_position.y, margin, 640 - margin)
