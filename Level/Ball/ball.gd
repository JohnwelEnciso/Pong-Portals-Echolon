extends RigidBody2D

var speed = 600
var direction = Vector2.ZERO


func _ready():
	randomize()
	direction.x  = [-1,1][randi() % 2]
	direction.y = [-1.2,-1,-0.8,-0.6,0.6,0.8,1,1.2][randi() % 8]
	gravity_scale = 0
	
func _physics_process(delta: float) -> void:
	
	var motion =  direction.normalized() * speed * delta
	var collision_object = move_and_collide(motion)
	if collision_object:
		direction = direction.bounce(collision_object.get_normal())
		
func stop_ball():
	speed = 0
	
func restart_ball():
	speed = 600
	direction.x  = [-1,1][randi() % 2]
	direction.y = [-1.2,-1,-0.8,-0.6,0.6,0.8,1,1.2][randi() % 8]
	gravity_scale = 0
