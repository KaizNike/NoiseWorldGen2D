extends Node
var dir = Vector2.ZERO

func _physics_process(delta: float) -> void:
	dir = Input.get_vector("ui_left","ui_right","ui_up","ui_down")
	$Showman.position += dir * 8
	var camera = $Showman
	var map_width = $NoiseWorldGen2D.get_used_rect().size.x
	camera.global_position.x = fmod(camera.global_position.x, map_width)
	#dir = Vector2.ZERO
	


func _on_button_l_button_down() -> void:
	dir = Vector2.LEFT
	pass # Replace with function body.


func _on_button_r_button_down() -> void:
	dir = Vector2.RIGHT
	pass # Replace with function body.


func _on_button_u_button_down() -> void:
	dir = Vector2.UP
	pass # Replace with function body.


func _on_button_d_button_down() -> void:
	dir = Vector2.DOWN
	pass # Replace with function body.


func _on_button_zoom_in_pressed() -> void:
	$Showman.zoom *= 1.15
	pass # Replace with function body.


func _on_button_zoom_out_pressed() -> void:
	$Showman.zoom *= 0.8
	clamp($Showman.zoom,0.65,50)
	pass # Replace with function body.
