def create_cart():
    cart = [100, 250, 75]

    if len(cart) == 0:
        print("Cart is empty")
    else:
        print("Cart Items:", cart)

create_cart()