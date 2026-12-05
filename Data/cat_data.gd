class_name CatData
extends Resource

enum Personality {
	DORMINHOCO,
	LIMPINHO,
	EXPLORADOR,
	ANTISSOCIAL,
	ENERGICO,
	AMOROSO,
}

@export var id: StringName
@export var display_name: String
@export var personality: Personality
