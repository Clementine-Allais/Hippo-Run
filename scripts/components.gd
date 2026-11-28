extends Node
class_name Components

func getComponent(componentPath: NodePath):
	var component = get_node_or_null(componentPath)
	if not component:
		printerr("Le component n'existe pas dans " + get_parent().name)
		return null
	
	return component
	
