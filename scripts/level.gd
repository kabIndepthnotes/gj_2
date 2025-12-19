# level.gd
extends Node2D
# @{export_vars}
# onready_vars
@onready var tilemap = $LightPlatforms
const plat = preload("res://scenes/platform.tscn")

# @{vars}
# builtin_functions
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for cellpos in tilemap.get_used_cells():
		# var cell = tilemap.get_cellv(cellpos)
		# var cell_coord = Vector2i(9,9)
		var source_id = tilemap.get_cell_source_id(cellpos)
		var atlas_coords = tilemap.get_cell_atlas_coords(cellpos)
		if source_id == 0:
			var object = plat.instantiate()
			# print(atlas_coords) # debug
			object.position = tilemap.map_to_local(atlas_coords) * tilemap.scale
			add_child(object)
			tilemap.set_cell(cellpos,-1)

# @{custom_functions}


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	pass
