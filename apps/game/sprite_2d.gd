extends Node2D

@onready var light = get_parent().find_child("PointLight2D*", false,false)
@onready var area = get_parent().get_node_or_null("Area2D")
func _process(_delta):
	if Input.is_action_just_pressed("interaction"):
		for body in area.get_overlapping_bodies():
			if body.is_in_group("player") or body.is_in_group("lumi"):
				light.visible = !light.visible
				print("Lantern ON/OFF")
				break
