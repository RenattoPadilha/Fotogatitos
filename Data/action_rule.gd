class_name ActionRule
extends Resource

## Representa uma regra de conteúdo fixa: "essa personalidade pode fazer
## essa ação, desde que exista um objeto com essa tag disponível".
##
## Cada instância dessa Resource deve ser salva como um arquivo .tres
## separado (ex: res://data/action_rules/sleeping.tres), formando uma
## biblioteca de regras que o ActionResolver vai consultar.

@export var id: StringName
@export var personality: CatData.Personality
@export var required_tag: StringName = &""
@export var weight: float = 1.0
