extends Area2D

var isActive = true

func _on_body_entered(body):
	
	
		if not isActive:
			return
	
	
		if body.has_method("RechargeEnergy"):
			body.RechargeEnergy()
			Reset()

func Reset():
	isActive = true
