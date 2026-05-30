class Employee:
    def work(self):
        print("Employee Working")

class Developer(Employee):
    def work(self):
        print("Developer Coding")

class Manager(Employee):
    def work(self):
        print("Manager Managing")

employees = [Developer(), Manager()]

for emp in employees:
    emp.work()