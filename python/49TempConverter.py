class Converter:

    def c_to_f(self, c):
        return (c * 9/5) + 32

    def c_to_k(self, c):
        return c + 273.15

obj = Converter()

c = float(input("Enter Celsius: "))

print("Fahrenheit:", round(obj.c_to_f(c), 2))
print("Kelvin:", round(obj.c_to_k(c), 2))