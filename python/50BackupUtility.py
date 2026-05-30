import shutil

try:
    source = "sample.txt"
    destination = "backup_sample.txt"

    shutil.copy(source, destination)

    with open("backup.log", "a") as log:
        log.write("Backup completed\n")

    print("Backup Successful")

except FileNotFoundError:
    print("File not found")

except PermissionError:
    print("Permission denied")