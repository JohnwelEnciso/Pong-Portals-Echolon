extends Node2D




func _on_high_portal_blue_body_entered(body: Node2D) -> void:
	var ball = get_parent().get_node("Ball")
	ball.position = Vector2(580,720 - position.y)
	print("high blue")


func _on_high_portall_red_body_entered(body: Node2D) -> void:
	var ball = get_parent().get_node("Ball")
	ball.position = Vector2(700,720 - position.y)
	print("high red")
