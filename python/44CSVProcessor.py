import csv

employees = []

with open("employees.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        row["salary"] = int(row["salary"])
        employees.append(row)

high_salary = [e for e in employees if e["salary"] > 50000]

avg_salary = sum(e["salary"] for e in employees) / len(employees)

print("High Salary Employees:", high_salary)
print("Average Salary:", avg_salary)