# Create a list of 5 cities
cities = ["Delhi", "Mumbai", "Chennai", "Hyderabad", "Bangalore"]

# Print the first city
print(cities[0])

# Print the last city
print(cities[-1])

# Add a new city
cities.append("Pune")

# Print the updated list
print(cities)

# List of transaction amounts
transactions = [1000, 6000, 3000, 8000, 2000]

# Print amounts greater than 5000
for amount in transactions:
    if amount > 5000:
        print(amount)

# Create a tuple of employee IDs
employee_ids = (101, 102, 103, 104, 105)

# Print tuple length
print(len(employee_ids))

# Print second element
print(employee_ids[1])

# Loop through the tuple
for emp_id in employee_ids:
    print(emp_id)

# Create a set with duplicate values
numbers = {10, 20, 30, 20, 40, 10}

# Print the set
print(numbers)

# Create a set of visitor IDs
visitors = {"V101", "V102", "V103", "V101", "V104"}

# Print total unique visitors
print(len(visitors))

# Create a student dictionary
student = {
    "name": "Bhavana",
    "age": 25,
    "course": "Python"
}

# Print all values using a loop
for value in student.values():
    print(value)

# Create employee dictionary
employee = {
    "id": 101,
    "name": "Bhavana",
    "salary": 50000
}

# Update salary
employee["salary"] = 65000

# Print dictionary
print(employee)