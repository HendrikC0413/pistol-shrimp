extends Node2D
## Escena del enemigo a instanciar.
@export var enemy_scene: PackedScene
## Puntuación del jugador.
var score := 0

@onready var player = $Player
@onready var bullet_container = $BulletContainer
@onready var enemy_container = $EnemyContainer


func _ready():
	## Inicializa el estado del juego.
	start_game()
	position_player()


func start_game():
	## Reinicia la puntuación.
	score = 0


func spawn_enemy():
	## Instancia un enemigo en una posición aleatoria de pantalla.
	var enemy = enemy_scene.instantiate()
	enemy.global_position = Vector2(
		randf_range(0, 360),
		randf_range(0, 640)
	)

	enemy_container.add_child(enemy)


func add_bullet(bullet):
	## Añade una bala al contenedor correspondiente.
	bullet_container.add_child(bullet)


func clear_game():
	## Limpia todas las balas y enemigos activos.
	for b in bullet_container.get_children():
		b.queue_free()

	for e in enemy_container.get_children():
		e.queue_free()


func add_score(value := 1):
	## Incrementa la puntuación del jugador.
	score += value

func position_player():
	## Coloca al jugador en posición inicial centrada inferior.
	player.global_position = Vector2(
		360 / 2,   # centro horizontal
		640 - 100  # abajo con margen
	)
