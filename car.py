class Car:
    def __init__(self, brand, color):
        self.brand = brand
        self.color = color

car1 = Car("Toyota", "Red")
car2 = Car("Honda", "Blue")
car3 = Car("Hyundai", "Black")

print("Car 1:", car1.brand, "-", car1.color)
print("Car 2:", car2.brand, "-", car2.color)
print("Car 3:", car3.brand, "-", car3.color)