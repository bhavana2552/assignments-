# Create transactions.txt
file = open("transactions.txt", "w")
file.write("1000\n")
file.write("2500\n")
file.write("1500\n")
file.write("3000\n")
file.write("2000\n")
file.close()

# Read file and calculate total
try:
    file = open("transactions.txt", "r")

    total = 0
    print("Transaction Amounts:")

    for amount in file:
        amount = int(amount.strip())
        print(amount)
        total += amount

    print("Total Transaction Value:", total)

    file.close()

except FileNotFoundError:
    print("File not found.")

except Exception as e:
    print("Error:", e)