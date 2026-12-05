class_name ObjectData
extends Resource

@export var id: StringName
@export var display_name: String
#Potencial problema nas tags, seria bom um Enum
@export var tags: Array[StringName] = []
## Fixado em 1 na v0.1, já que só existe 1 gatinho no jogo ainda, mas deve ser expandido.
@export var interaction_point_count: int = 1
