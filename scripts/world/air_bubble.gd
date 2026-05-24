extends Area2D

@export var refill_amount: float = 45.0


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		var amount := refill_amount
		if OxygenManager.config:
			amount = OxygenManager.config.bubble_refill_amount
		OxygenManager.refill(amount)
