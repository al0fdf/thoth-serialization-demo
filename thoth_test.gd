extends Node2D


func remove_sprites():
	$ChildContainer/FirstSprite.queue_free()
	$ChildContainer/SecondSprite.queue_free()

func _ready() -> void:
	# First run scene once calling thoth_save()
	#thoth_save()
	# Then comment out thoth_save and run with thoth_load() uncommented
	thoth_load()

func thoth_save():
	# Print current scene before saving
	print_tree_pretty()
	
	# Try to load existing state
	$Savestate.load_game_state()
	
	# Pack state, and save to file
	$Savestate.pack_level(self)
	$Savestate.save_game_state()

func thoth_load():
	# Remove sprite nodes an ensure they are removed
	remove_sprites()
	await get_tree().process_frame
	print_tree_pretty()
	
	# Try to load state from save file
	$Savestate.load_game_state()
	$Savestate.unpack_level(self)
