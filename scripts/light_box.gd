# light_box.gd
extends Area2D
# @{export_vars}
# @{onready_vars}
signal turn_on
# @{vars}
# @{builtin_functions}
# @{custom_functions}


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var laser = get_node('/root/Main/Player/Gun/LightBeam') 
	laser.shine.connect(_on_laser_shine)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_laser_shine():
	turn_on.emit()

