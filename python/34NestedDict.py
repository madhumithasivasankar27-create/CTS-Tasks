def get_salary():
    employees = {
        "IT": {
            "John": 50000,
            "Mary": 60000
        }
    }

    dept = "IT"
    emp = "John"

    if dept in employees and emp in employees[dept]:
        print("Salary:", employees[dept][emp])

get_salary()