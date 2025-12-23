extends CharacterBody3D


var SPEED = 6
const JUMP_VELOCITY = 4.5
var mous = 0.4
@onready var camera_3d: Camera3D = $Camera3D

func _enter_tree() -> void:
	set_multiplayer_authority(str(name).to_int())

func _ready() -> void:
	if not is_multiplayer_authority(): return
	camera_3d.current = true 
	Input.mouse_mode=Input.MOUSE_MODE_CAPTURED
func _input(event: InputEvent) -> void:
	
	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x * mous))
		camera_3d.rotate_x(deg_to_rad(-event.relative.y * mous))
		camera_3d.rotation.x = clamp(camera_3d.rotation.x , deg_to_rad(-90), deg_to_rad(90))



func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	if Input.is_action_pressed("run"):
		SPEED = 12
	else :
		SPEED = 6
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("left", "right", "up", "down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
