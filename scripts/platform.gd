# platform.gd
extends StaticBody2D
# @{export_vars}
# onready_vars
@onready var col = $CollisionShape2D
@onready var lb = get_node("LightShape/LightBox")

# @{vars}
# builtin_functions
func _ready() -> void:
	visible = false
	# col.disabled = true # 
	var laser = get_node('/root/Main/Player/Gun/LightBeam') 
	laser.shine.connect(_on_laser_hit)
# func _physics_process() -> void:
# 	pass

# custom_functions
func _on_laser_hit(obj):
	# print("object is", obj) # debug
	if obj == self.lb:
		visible = true
		# col.disabled = false
		print("ON!")
