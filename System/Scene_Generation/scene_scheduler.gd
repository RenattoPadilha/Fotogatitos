class_name SceneScheduler
extends Resource

@export var min_interval_seconds: float = 300.0
var _elapsed_since_last_generation: float = 0.0

func advance_time(delta: float) -> bool:
	_elapsed_since_last_generation += delta
	if _elapsed_since_last_generation >= min_interval_seconds:
		_elapsed_since_last_generation = 0.0
		return true
	return false
