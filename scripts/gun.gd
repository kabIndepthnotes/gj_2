# gun.gd
extends Sprite2D
# @{export_vars}
# @{onready_vars}
# @{vars}
# @{builtin_functions}
# @{custom_functions}


@onready var laser := $LightBeam

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	laser.set_is_casting(Input.is_action_pressed("fire"))
