extends Sprite2D

@export var options : Array[Node2D]
@export var optionSizes : Array[float]
@export var offsets : Array[float]
@export var menus : Array[Node2D]
@export var distance : float
@export var enterDist : float = 5.0

var loopIndex : int = 0

var selectorEnabled : bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (!selectorEnabled):
		return
	
	loopIndex = 0
	var count : int = min(options.size(), min(optionSizes.size(), offsets.size()))
	
	for i in range(count):
		var option = options[i]
		var option_size = optionSizes[i]
		var offset = offsets[i]
		distance = option.global_position.distance_to(get_global_mouse_position())
		
		if (distance < enterDist * option_size):
			global_position = option.global_position + Vector2.DOWN * offset
			
			if (get_parent().canvasItem.visible && Input.is_action_just_pressed("click")):
				if (i < menus.size()):
					selectorEnabled = false
					menus[i].OpenMenu()
				else:
					selectorEnabled = true
		
		loopIndex += 1
