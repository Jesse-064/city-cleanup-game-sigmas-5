extends CharacterBody3D

@onready var head: Node3D = $Head
@onready var hand: Node3D = $Head/Hand
@onready var standing_collision: CollisionShape3D = $CollisionShape
@onready var crouching_collision: CollisionShape3D = $CollisionShapeCrouching
@onready var bullet = preload("res://scenes/objects/bullet.tscn")

@onready var pause_menu = $EscapeMenu
@onready var death_screen = $DeathScreen
@onready var options = $Options

var mouse_sens: float = 0.1

const MAX_VELOCITY_AIR = 1.0
const MAX_VELOCITY_GROUND = 6.0
const MAX_ACCELERATION = 10 * MAX_VELOCITY_GROUND
const GRAVITY = 9.8
const STOP_SPEED = 1
const JUMP_IMPULSE = sqrt(2 * GRAVITY * 0.85)

var friction = 8

var direction = Vector3()
var wish_jump: bool
var wish_shoot: bool
var crouching: bool
var dashing: bool
var shoot_timer: float

func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta):
	process_input()
	process_weapons(delta)
	process_movement(delta)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("quit"):
		pause_menu.visible = not pause_menu.visible
		var mousemode = Input.MOUSE_MODE_VISIBLE if pause_menu.visible else Input.MOUSE_MODE_CAPTURED
		Input.set_mouse_mode(mousemode)
	if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		if event is InputEventMouseMotion:
			self.rotate_y(deg_to_rad(-event.relative.x * mouse_sens))
			head.rotate_x(deg_to_rad(-event.relative.y * mouse_sens))
			head.rotation.x = clamp(head.rotation.x, deg_to_rad(-90), deg_to_rad(90))
		
	if Input.is_action_pressed("crouch"):
		crouching = true
		friction = 1
		head.position.y = 1.8
		standing_collision.disabled = true
		crouching_collision.disabled= false
	else:
		crouching = false
		friction = 8
		head.position.y = 1.8
		standing_collision.disabled = false
		crouching_collision.disabled= true

func process_input():
	direction = Vector3()
	direction = -Input.get_axis("backward", "forward") * transform.basis.z + Input.get_axis("left", "right") * transform.basis.x
	wish_jump = Input.is_action_just_pressed("jump")
	wish_shoot = Input.is_action_pressed("shoot")
	dashing = Input.is_action_just_pressed("dash")
	if Input.is_action_just_pressed("launch"):
		force_set_velocity(Vector3(0, 0, 5))



func process_weapons(delta):
	if wish_shoot and shoot_timer <= 0:
		var new_bullet = bullet.instantiate()
		add_sibling(new_bullet)
		new_bullet.global_transform = hand.global_transform
	if shoot_timer > 0:
		shoot_timer -= delta
	else:
		shoot_timer = 0.1

func process_movement(delta):
	var wish_dir = direction.normalized()

	if dashing:
		force_set_velocity(direction * 10)
	
	if is_on_floor():
		if wish_jump:
			velocity.y = JUMP_IMPULSE
			velocity = update_velocity_air(wish_dir, delta)
			wish_jump = false
		else:
			velocity = update_velocity_ground(wish_dir, delta)
	else:
		velocity.y -= GRAVITY * delta
		velocity = update_velocity_air(wish_dir, delta)

	move_and_slide()

func accelerate(wish_dir: Vector3, max_velocity: float, delta):
	var current_speed = velocity.dot(wish_dir)
	var add_speed = clamp(max_velocity - current_speed, 0, MAX_ACCELERATION * delta)
	
	return velocity + add_speed * wish_dir

func force_set_velocity(dir: Vector3):
	velocity = dir

func update_velocity_ground(wish_dir: Vector3, delta):
	var speed = velocity.length()
	
	if speed != 0:
		var control = max(STOP_SPEED, speed)
		var drop = control * friction * delta
		
		velocity *= max(speed - drop, 0) / speed
	
	return accelerate(wish_dir, MAX_VELOCITY_GROUND, delta)
	
func update_velocity_air(wish_dir: Vector3, delta):
	return accelerate(wish_dir, MAX_VELOCITY_AIR, delta)


func _on_escape_menu_switch_to_death_screen() -> void:
	pause_menu.visible = false
	death_screen.visible = true

func _on_escape_menu_switch_to_options() -> void:
	pause_menu.visible = false
	options.visible = true

func _on_options_switch_back_to_escape_screen() -> void:
	pause_menu.visible =true
	options.visible = false
