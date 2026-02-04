extends Node

var PlayerScore = 0
var OpponentScore = 0

func _on_left_wall_body_entered(body: Node2D) -> void:
	$Ball.position = Vector2(640,360)
	PlayerScore += 1
	get_tree().call_group('BallGroup', 'stop_ball')
	$Timer.start()


func _on_right_wall_body_entered(body: Node2D) -> void:
	$Ball.position = Vector2(640,360)
	OpponentScore += 1
	get_tree().call_group('BallGroup', 'stop_ball')
	$Timer.start()
	
func _process(delta: float) -> void:
	$PlayerScore.text = str(PlayerScore)
	$OpponentScore.text = str(OpponentScore)


func _on_timer_timeout():
	get_tree().call_group('BallGroup', 'restart_ball')
	
