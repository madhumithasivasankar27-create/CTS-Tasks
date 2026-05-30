class Employee:
    def __init__(self, name):
        self.name = name

    def display(self):
        print(self.name)

e1 = Employee("John")
e2 = Employee("Mary")

e1.display()
e2.display()