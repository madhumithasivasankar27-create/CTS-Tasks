import json

class Employee:
    def __init__(self, emp_id, name, salary):
        self.emp_id = emp_id
        self.name = name
        self.salary = salary

    def __str__(self):
        return f"{self.emp_id} - {self.name} - {self.salary}"

employees = {
    1: Employee(1, "John", 50000),
    2: Employee(2, "Mary", 60000)
}

data = {k: vars(v) for k, v in employees.items()}

with open("emps.json", "w") as f:
    json.dump(data, f)

with open("emps.json", "r") as f:
    loaded = json.load(f)

for emp in loaded.values():
    print(emp)