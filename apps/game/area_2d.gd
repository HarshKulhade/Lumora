extends Area2D

var player_near: bool = false
var is_lit: bool = false

@onready var lantern_light = get_parent().get_node("PointLight2D")
@onready var lantern_sprite = get_parent().get_node("Sprite2D")


func _ready():
	is_lit = false
	lantern_light.visible = false
	lantern_sprite.modulate = Color.WHITE
	print("Lantern 1 Ready")


func _process(_delta):
	if player_near and Input.is_action_just_pressed("interaction"):
		is_lit = !is_lit
		lantern_light.visible = is_lit

		if is_lit:
			lantern_sprite.modulate = Color(1.5, 1.5, 1.5)
			print("Lantern 1 ON!")
		else:
			lantern_sprite.modulate = Color.WHITE
			print("Lantern 1 OFF!")


func _on_body_entered(body):
	if body.is_in_group("player") or body.is_in_group("lumi"):
		player_near = true
		print("Player near Lantern 1 - Press E")


func _on_body_exited(body):
	if body.is_in_group("player") or body.is_in_group("lumi"):
		player_near = false
		print("Player left Lantern 1")
