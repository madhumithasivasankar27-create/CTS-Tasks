def area(length, width):
    if length <= 0 or width <= 0:
        return "Invalid Input"

    return length * width

print("Area =", area(5, 3))