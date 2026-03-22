extends Node
class_name ThothSerializable

@export var transform: bool = true
@export var children: bool = true
@export var variables: Array[String] = []

static func _serialize_get_serializable(object):
	#find if object is serializable
	for child in object.get_children():
		print("Looking through child %s of object %s to find serializeable" % [child, object])
		if child is ThothSerializable:
			return child
	print("Could not find serializeable in %s" % object)
	return null
