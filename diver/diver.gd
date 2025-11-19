extends CharacterBody2D

const SPEED = 300.0
var invincible = false
var just_started = true

func _ready() -> void:
	start_invincibility()
	
	for shark in get_tree().get_nodes_in_group("danger"):
		if shark == self:
			continue
		var shark_area = shark.get_node("danger area")
		shark_area.body_entered.connect(_on_shark_area_entered)
	
	add_to_group("danger")
func _process(_delta: float) -> void:
	if $death.is_stopped() or just_started:
		
		var direction = Input.get_vector("left","right","up","down")
		velocity = direction * SPEED
		move_and_slide()
	
		if direction != Vector2.ZERO:
			rotation = direction.angle()
			flip_sprite_based_on_angle(rotation)
		
		
func flip_sprite_based_on_angle(angle: float):
	
	var chara = $"."
	
	if angle >= deg_to_rad(90) and angle <= deg_to_rad(270) or angle <= deg_to_rad(-90) and angle >= deg_to_rad(-270):
		chara.scale.y = -1 * abs(chara.scale.y) 
	else:
		chara.scale.y = abs(chara.scale.y)

func _on_shark_area_entered(body):
	if body == self and not invincible:
		position = Vector2(get_viewport_rect().size.x/2, get_viewport_rect().size.y/2)
		Globals.health -=1
		start_invincibility()
	
func start_invincibility():

	$death.start()
	
	$blinkPlayer.play("blinking")
	invincible = true

func _on_invincibility_timeout():
	
	$blinkPlayer.stop()
	$".".modulate = Color(1,1,1,1)
	invincible = false
	just_started = false
