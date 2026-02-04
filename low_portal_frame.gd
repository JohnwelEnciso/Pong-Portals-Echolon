extends Node2D




func _on_low_portall_red_body_entered(body: Node2D) -> void:
	var ball = get_parent().get_node("Ball")
	ball.position = Vector2(600, abs(position.y))
	print("low red")


func _on_low_portal_blue_body_entered(body: Node2D) -> void:
	var ball = get_parent().get_node("Ball")
	ball.position = Vector2(680, position.y)
	print("low blue")
