def split_bill(total_bill, people):
    if people <= 0:
        return "Invalid"
    share = total_bill // people
    print("Individual Share:", share)

split_bill(1250, 4)
