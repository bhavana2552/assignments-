class Patient:
    def __init__(self, patient_name, doctor_name, bill_amount):
        self.patient_name = patient_name
        self.doctor_name = doctor_name
        self.bill_amount = bill_amount

p1 = Patient("Bhavana", "Dr. Sharma", 2500)
p2 = Patient("Akhila", "Dr. Reddy", 3000)
p3 = Patient("Teju", "Dr. Kumar", 1800)
p4 = Patient("Manasa", "Dr. Rao", 2200)
p5 = Patient("Vinni", "Dr. Patel", 2700)

print(p1.patient_name, "-", p1.doctor_name, "-", p1.bill_amount)
print(p2.patient_name, "-", p2.doctor_name, "-", p2.bill_amount)
print(p3.patient_name, "-", p3.doctor_name, "-", p3.bill_amount)
print(p4.patient_name, "-", p4.doctor_name, "-", p4.bill_amount)
print(p5.patient_name, "-", p5.doctor_name, "-", p5.bill_amount)