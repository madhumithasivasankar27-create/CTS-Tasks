class Product:
    def __init__(self, name, stock):
        self.name = name
        self.stock = stock

class Perishable(Product):
    pass

class Electronics(Product):
    pass

inventory = {
    "Milk": 5,
    "Laptop": 20,
    "Bread": 3
}

low_stock = {
    item for item, stock in inventory.items()
    if stock < 10
}

print("Inventory")

for item, stock in inventory.items():
    print(item, ":", stock)

print("\nLow Stock Alerts")
print(low_stock)