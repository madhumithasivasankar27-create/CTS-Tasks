def merge_employee():
    emp1 = {"name": "John"}
    emp2 = {"salary": 50000}

    emp1.update(emp2)

    print(emp1)

merge_employee()