extends Node

signal turn_changed(is_player_turn: bool)

var is_player_turn: bool = true

func _ready() -> void:
	turn_changed.emit(is_player_turn)

func player_attack() -> void:
	if not is_player_turn:
		return
		
	print("--- دور اللاعب: الهجوم! ---")
	var d20 = randi_range(1, 20)
	var enemy_armor_class = 12
	var attack_bonus = 3
	var total = d20 + attack_bonus
	
	print("رميت النرد: ", d20, " + ", attack_bonus, " = ", total)
	
	if d20 == 20:
		print("🔥 إصابة حرجة (Critical Hit)!")
	elif d20 == 1:
		print("💀 إخفاق حرج (Critical Miss)!")
	elif total >= enemy_armor_class:
		print("⚔️ إصابة ناجحة! (Hit)")
	else:
		print("❌ أخطأت! (Miss)")
		
	end_turn()

func end_turn() -> void:
	is_player_turn = false
	turn_changed.emit(is_player_turn)
	print("--- دور العدو ---")
	
	await get_tree().create_timer(2.0).timeout
	is_player_turn = true
	turn_changed.emit(is_player_turn)
	print("--- عاد دور اللاعب ---")
