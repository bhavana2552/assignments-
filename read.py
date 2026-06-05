file = open("students.txt", "r")

for name in file:
    print(name.strip())

file.close()