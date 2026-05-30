import json

students = {}

def add_grade(name, grade):
    if 0 <= grade <= 100:
        students.setdefault(name, []).append(grade)

def calculate_gpa(name):
    grades = students.get(name, [])
    if grades:
        return sum(grades) / len(grades)
    return 0

add_grade("John", 85)
add_grade("John", 90)
add_grade("Mary", 80)

print("John GPA:", calculate_gpa("John"))
print("Mary GPA:", calculate_gpa("Mary"))

class_avg = sum(
    calculate_gpa(name) for name in students
) / len(students)

print("Class Average:", class_avg)

with open("grades.json", "w") as f:
    json.dump(students, f)