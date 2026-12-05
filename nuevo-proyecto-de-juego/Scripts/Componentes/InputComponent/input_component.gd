class_name InputComponent
extends Node

signal jump_pressed

var move_direction: float = 0.0

func _physics_process(_delta: float) -> void:
	move_direction = Input.get_axis("ui_left", "ui_right")

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		jump_pressed.emit()
