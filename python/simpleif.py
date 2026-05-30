def check_pass(marks):
    if marks < 0 or marks > 100:
        print("Invalid Marks")
    elif marks >= 50:
        print("Pass")
    else:
        print("Fail")

marks = 75
check_pass(marks)