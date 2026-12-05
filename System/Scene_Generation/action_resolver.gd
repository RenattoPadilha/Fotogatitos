class_name ActionResolver
extends RefCounted

class ActionDecision:
	var rule: ActionRule
	var object_data: ObjectData

	func _init(p_rule: ActionRule, p_object_data: ObjectData) -> void:
		rule = p_rule
		object_data = p_object_data


## Retorna a ActionDecision (regra + objeto) escolhida por sorteio ponderado
## entre as regras válidas para esse gato, ou null se nenhuma for válida.
static func resolve_action(
	cat_data: CatData,
	available_objects: Array[ObjectData],
	rules: Array[ActionRule]
) -> ActionDecision:
	var valid_rules := _filter_valid_rules(cat_data, available_objects, rules)
	if valid_rules.is_empty():
		return null
	var chosen_rule := _weighted_pick(valid_rules)
	var chosen_object := _pick_object_with_tag(available_objects, chosen_rule.required_tag)
	return ActionDecision.new(chosen_rule, chosen_object)


## Filtra as regras que respeitem o seguinte: 
## (a) personalidade do gato
## (b) não exigem objeto ou existe algum objeto disponível com a tag exigida
static func _filter_valid_rules(
	cat_data: CatData,
	available_objects: Array[ObjectData],
	rules: Array[ActionRule]
) -> Array[ActionRule]:
	var valid: Array[ActionRule] = []
	for rule in rules:
		if rule.personality != cat_data.personality:
			continue
		if rule.required_tag != &"" and not _has_object_with_tag(available_objects, rule.required_tag):
			continue
		valid.append(rule)
	return valid


## Verifica se existe, entre os objetos disponíveis, algum com a tag pedida.
static func _has_object_with_tag(objects: Array[ObjectData], tag: StringName) -> bool:
	for object_data in objects:
		if tag in object_data.tags:
			return true
	return false

static func _weighted_pick(rules: Array[ActionRule]) -> ActionRule:
	var total_weight := 0.0
	for rule in rules:
		total_weight += rule.weight

	var roll := randf() * total_weight
	var accumulated := 0.0
	for rule in rules:
		accumulated += rule.weight
		if roll <= accumulated:
			return rule

	return rules[-1] # fallback de segurança contra erro de arredondamento de float

## Escolhe um objeto aleatório entre os disponíveis que tenham a tag pedida
static func _pick_object_with_tag(objects: Array[ObjectData], tag: StringName) -> ObjectData:
	if tag == &"":
		return null
	var matching: Array[ObjectData] = []
	for object_data in objects:
		if tag in object_data.tags:
			matching.append(object_data)
	return matching.pick_random()
