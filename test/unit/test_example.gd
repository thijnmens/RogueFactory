extends GutTest


func test_main_scene_loads() -> void:
	var scene: PackedScene = load("res://scenes/main.tscn")
	assert_not_null(scene, "main scene should load")
	var main := scene.instantiate()
	add_child_autofree(main)
	assert_eq(main.name, "Main")
