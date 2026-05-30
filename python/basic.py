def greet():
    name = input("Enter your name: ")
    if name.strip() == "":
        print("Name cannot be empty")
    else:
        print("Hello,", name)

greet()