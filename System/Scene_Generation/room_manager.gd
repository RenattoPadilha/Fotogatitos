class_name RoomManager
extends Node

signal action_decided(cat_data: CatData, rule: ActionRule, object_data: ObjectData)

## Biblioteca de regras fixas de conteúdo (ver ActionRule).
@export var action_rules: Array[ActionRule] = []

@export var scheduler: SceneScheduler

## Estado da sala. Por enquanto injetado via código (dados fictícios),
## até existir o sistema de leitura real da sala (passos 1 e 2 do fluxo
## original, ainda não implementados).
var _cats: Array[CatData] = []
var _objects: Array[ObjectData] = []

func _process(delta: float) -> void:
	if scheduler.advance_time(delta):
		_generate_new_scenes()

## Injeta o estado da sala (dados fictícios para teste, ou reais no futuro).
func set_room_state(cats: Array[CatData], objects: Array[ObjectData]) -> void:
	_cats = cats
	_objects = objects


## Para cada gato (em ordem embaralhada), resolve e decide uma nova ação.
## OBS: por enquanto todos os objetos são sempre considerados disponíveis
func _generate_new_scenes() -> void:
	var shuffled_cats := _cats.duplicate()
	shuffled_cats.shuffle()
	for cat_data in shuffled_cats:
		var decision := ActionResolver.resolve_action(cat_data, _objects, action_rules)
		if decision != null:
			action_decided.emit(cat_data, decision.rule, decision.object_data)
