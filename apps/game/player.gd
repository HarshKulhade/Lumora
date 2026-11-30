extends CharacterBody2D

@export var speed: float = 300.0

@onready var lumi = $lumi

func _physics_process(_delta):
	var direction = Vector2.ZERO

	direction.x = Input.get_axis("ui_left", "ui_right")
	direction.y = Input.get_axis("ui_up", "ui_down")

	velocity = direction.normalized() * speed
	move_and_slide()

func _process(delta):
	if lumi:
		lumi.position = lumi.position.lerp(
			Vector2(45, -25),
			delta * 3
		)


func _on_area_2d_body_entered(body: Node2D) -> void:
	pass # Replace with function body.


func _on_area_2d_area_exited(area: Area2D) -> void:
	pass # Replace with function body.
