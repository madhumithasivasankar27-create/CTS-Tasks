class CartItem:
    def __init__(self, name, price, quantity):
        self.name = name
        self.price = price
        self.quantity = quantity

class ShoppingCart:
    def __init__(self):
        self.items = []

    def add_item(self, item):
        self.items.append(item)

    def total(self):
        return sum(i.price * i.quantity for i in self.items)

cart = ShoppingCart()

cart.add_item(CartItem("Laptop", 50000, 1))
cart.add_item(CartItem("Mouse", 500, 2))

subtotal = cart.total()
gst = subtotal * 0.18

print("Subtotal:", subtotal)
print("GST:", gst)
print("Final:", subtotal + gst)