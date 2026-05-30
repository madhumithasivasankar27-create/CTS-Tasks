from datetime import datetime

class Task:
    def __init__(self, name, due_date, priority):
        self.name = name
        self.due_date = datetime.strptime(due_date, "%Y-%m-%d")
        self.priority = priority

tasks = [
    Task("Project", "2025-06-20", 1),
    Task("Assignment", "2025-06-15", 2),
    Task("Exam", "2025-06-25", 1)
]

tasks.sort(key=lambda x: x.due_date)

print("Task Schedule")

for task in tasks:
    print(task.name, task.due_date.date())

today = datetime.today()

print("\nOverdue Tasks")

for task in tasks:
    if task.due_date < today:
        print(task.name)