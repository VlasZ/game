extends Node2D

@onready var prompt: Label = $Prompt
var items = ["Зелье", "Посох", "Еда"]
var player_in_range := false
var is_opened := false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	prompt.hide()

func _process(delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("interact"):
		interact()

func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = true

		if is_opened:
			into_chest()
		else:
			prompt.text = "E — открыть"
		prompt.show()

func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = false
		prompt.hide()

func interact() -> void:
	if is_opened:
		if not items.is_empty():
			items.remove_at(0)
		into_chest()
		return
	is_opened = true
	into_chest()
	prompt.show()
	print("Сундук открыт")

func into_chest() -> void:
	if items.is_empty():
		prompt.text = "Внутри пусто"
	else:
		prompt.text = "Внутри:\n"
		for _item in items:
			prompt.text += _item + ", "
