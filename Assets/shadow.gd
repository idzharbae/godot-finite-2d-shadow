extends Node2D

@export var reference: Node2D
@export var flip_y_offset: float = 50.0

var original_scale
var original_position

func _ready():
	var angle = rad_to_deg(reference.global_position.direction_to(global_position).angle()) + 90;
	$Shadow.rotation = deg_to_rad(angle)
	$Shadow.material.set_shader_parameter("angle", rad_to_deg( $Shadow.rotation ))
	$Shadow.material.set_shader_parameter("max_dist", min(30, reference.global_position.distance_to(global_position)))

func _process(delta: float) -> void:
	var angle = rad_to_deg(reference.global_position.direction_to(global_position).angle()) + 90;
	$Shadow.rotation = deg_to_rad(angle)
	$Shadow.material.set_shader_parameter("angle", rad_to_deg(-1.0*$Shadow.rotation))
	$Shadow.material.set_shader_parameter("max_dist", min(30, reference.global_position.distance_to(global_position)))
