extends Node2D
@export var enemy_scene: PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func spawn_enemy():
	var enemy = enemy_scene.instantiate()

	enemy.global_position = Vector2(randf_range(0, 800), randf_range(0, 600))

	get_parent().get_node("EnemyContainer").add_child(enemy)
