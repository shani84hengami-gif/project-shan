extends Area2D

@export var speed: float = 75
@export var margin = 120 

var danger_area: Area2D
var direction: Vector2
var boost = false
var velocity: Vector2

func _ready():
	randomize()
	direction = Vector2.ZERO
	place_random()
	set_random_direction()

	danger_area = $"."
	danger_area.area_entered.connect(_on_danger_area_entered)
	
	add_to_group("fish")

	$boost_timer.timeout.connect(_on_boost_timer_timeout)

func _process(delta):
	if boost:
		velocity = direction * speed * 2.5 * delta
	else:
		velocity = direction * speed * delta
	position.x += velocity.x
	position.y += velocity.y
	
	# Rotate to face the direction of movement
	if direction != Vector2.ZERO:
		rotation = direction.angle()
		flip_sprite_based_on_angle(rotation)

	if is_near_edge():
		adjust_direction_away_from_edge()

func set_random_direction():
	direction = Vector2(randf_range(-1,1), randf_range(-1,1)).normalized()
	
func flip_sprite_based_on_angle(angle: float):
	var sprite = $Sprite2D
	if angle >= deg_to_rad(90) and angle <= deg_to_rad(270) or angle <= deg_to_rad(-90) and angle >= deg_to_rad(-270):
		sprite.scale.y = -1  # Flip horizontally
	else:
		sprite.scale.y = 1   # Normal orientation

func is_near_edge() -> bool:
	var viewport_rect = get_viewport_rect()
	var pos = position
	
	return (pos.x < margin or pos.x > (viewport_rect.size.x - margin) 
		or pos.y < margin or pos.y > (viewport_rect.size.y - margin))

func adjust_direction_away_from_edge():
	var viewport_rect = get_viewport_rect()
	var pos = position
	
	set_random_direction()

	if pos.x < margin:
		direction.x = abs(direction.x)  # Move right
	elif pos.x > viewport_rect.size.x - margin:
		direction.x = -abs(direction.x)  # Move left

	if pos.y < margin:
		direction.y = abs(direction.y)  # Move down
	elif pos.y > viewport_rect.size.y - margin:
		direction.y = -abs(direction.y)  # Move up

	direction = direction.normalized()

func _on_danger_area_entered(area: Area2D):
	# Check if the area belongs to another shark/player in group "danger"
	if area.get_parent().is_in_group("danger"):
		get_away_from_area(area.get_parent().position)

func get_away_from_area(area_position: Vector2):
	var pos = position
	
	# Calculate the base away direction
	var away_direction = (pos - area_position).normalized()
	
	# Introduce randomness by rotating the away direction slightly
	var random_angle = randf_range(-PI / 6, PI / 6)  # Rotate between -30 to +30 degrees
	away_direction = away_direction.rotated(random_angle).normalized()
	
	# Set the direction and normalize
	direction = away_direction.normalized()
	
	if not boost:
		boost = true
		$boost_timer.start(2)

func place_random():
	var limit = get_viewport_rect().size
	position.x = randi_range(margin,limit.x - margin)
	position.y = randi_range(margin,limit.y - margin)
	
func _on_boost_timer_timeout() -> void:
	boost = false
