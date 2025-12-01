extends Node
class_name CurrencyManager

# Huidige currency (bijv. gold, scrap, souls, etc.)
var currency: int = 0


# Voeg geld toe
func add_currency(amount: int) -> void:
	if amount <= 0:
		return

	currency += amount
	print("Currency toegevoegd:", amount, "Totaal:", currency)


# Check of speler genoeg geld heeft
func can_afford(cost: int) -> bool:
	return currency >= cost


# Probeer te betalen
# geeft true terug als betalen lukt
func spend_currency(cost: int) -> bool:
	if cost <= 0:
		return true

	if not can_afford(cost):
		print("Niet genoeg currency! Nodig:", cost, "Heb:", currency)
		return false

	currency -= cost
	print("Betaald:", cost, "Over:", currency)
	return true


# Handig voor UI
func get_currency() -> int:
	return currency


# Reset bij nieuwe run
func reset_currency(start_amount: int = 0) -> void:
	currency = start_amount
