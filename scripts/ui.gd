extends CanvasLayer

@onready var turn_manager = get_node("../TurnManager")
@onready var attack_button = $AttackButton

func _ready() -> void:
	attack_button.pressed.connect(_on_attack_pressed)
	turn_manager.turn_changed.connect(_on_turn_changed)

func _on_attack_pressed() -> void:
	turn_manager.player_attack()

func _on_turn_changed(is_player_turn: bool) -> void:
	attack_button.disabled = not is_player_turn
	attack_button.text = "هجوم (دورك!)" if is_player_turn else "انتظر... (دور العدو)"
