def calculate(a, b, op):
    try:
        if op == "+":
            return a + b
        elif op == "-":
            return a - b
        elif op == "*":
            return a * b
        elif op == "/":
            return a / b
    except ZeroDivisionError:
        return "Cannot divide by zero"

try:
    a = float(input("Enter First Number: "))
    b = float(input("Enter Second Number: "))
    op = input("Enter Operator (+,-,*,/): ")

    print("Result =", calculate(a, b, op))

except ValueError:
    print("Invalid Input")