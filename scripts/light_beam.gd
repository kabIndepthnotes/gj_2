# light_beam.gd
# @tool # run in editor as well as runtime
extends RayCast2D
# export_vars
@export var cast_speed := 7000.0 # how fast the laser fires
@export var max_length := 1400.0
@export var is_casting := false: set = set_is_casting
@export var color := Color.WHITE: set = set_color
@onready var line_2d: Line2D = $Line2D

# signals
signal shine

# @{onready_vars}
# @{vars}
# builtin_functions
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	target_position.x = move_toward(
		target_position.x, max_length, cast_speed*delta
)
	# laser_collision
	var laser_end_position := target_position
	force_raycast_update() # no 1 frame delay
	if is_colliding():
		# laser_end_position = to_local(get_collision_point())
		# send_signal_to_shine
		if is_casting:
			var target = get_collider() # A CollisionObject2D.
			print(target) # debug
		
			# <c-c> <c-v> programming
			var shape_id = get_collider_shape() # The shape index in the collider.
			var owner_id = target.shape_find_owner(shape_id) # The owner ID in the collider.
			var shape = target.shape_owner_get_owner(owner_id)
		
			# shine.emit()
			emit_signal("shine", shape)
			# target._on_laser_shine()

	line_2d.points[1] = laser_end_position
	# var laser_start_position := line_2d.points[0]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	line_2d.visible = false
	set_color(color)
	set_is_casting(is_casting)
	# print(is_casting)
	set_collide_with_areas(true)

# custom_functions
func set_is_casting(new_value: bool) -> void:
	if is_casting == new_value:
		return
	is_casting = new_value
	
	set_physics_process(is_casting) # prevent unwanted collisions
	enabled = is_casting
	line_2d.visible = is_casting

	if not is_casting:
		target_position = Vector2.ZERO
		line_2d.points[1] = Vector2.ZERO


func set_color(new_color: Color) -> void:
	color = new_color

	if line_2d == null:
		return

	line_2d.modulate = new_color

# @{debug}
