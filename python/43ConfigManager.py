import configparser

config = configparser.ConfigParser()
config.read("db.ini")

if "DATABASE" in config:
    print("Host:", config["DATABASE"]["host"])
    print("User:", config["DATABASE"]["user"])
else:
    print("Configuration missing")