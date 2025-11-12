extends Area2D

var isOverDoor := false


func _on_area_2d_body_entered(body: Node2D) -> void:
	isOverDoor = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	isOverDoor = false
	
	
func doorOpening():
	if isOverDoor == true:
		$AnimatedSprite2D.play("open")

func _process(delta: float) -> void:
	if isOverDoor:
		$Sprite2D.texture_changed
		$Sprite2D/AnimatedSprite2D.play("open")
	else:
		$Sprite2D/AnimatedSprite2D.play("closed")
		
	 
