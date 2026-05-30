import math

def area_circle(radius):
    if radius <= 0:
        print("Invalid Radius")
        return

    area = math.pi * radius ** 2
    print(f"Area = {area:.2f}")

area_circle(5)