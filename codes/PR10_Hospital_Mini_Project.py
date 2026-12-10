import mysql.connector
import sys

def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="password",
        database="HospitalDB"
    )

def add_doctor():
    doc_id = int(input("Enter Doctor ID: "))
    name = input("Enter Doctor Name: ")
    spec = input("Enter Specialization: ")
    dept_id = int(input("Enter Department ID: "))
    salary = float(input("Enter Salary: "))
    
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("INSERT INTO Doctor VALUES (%s, %s, %s, %s, %s)", (doc_id, name, spec, dept_id, salary))
    conn.commit()
    cur.close()
    conn.close()
    print("Doctor added successfully.")

def add_patient():
    pat_id = int(input("Enter Patient ID: "))
    name = input("Enter Patient Name: ")
    age = int(input("Enter Age: "))
    gender = input("Enter Gender: ")
    
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("INSERT INTO Patient VALUES (%s, %s, %s, %s)", (pat_id, name, age, gender))
    conn.commit()
    cur.close()
    conn.close()
    print("Patient added successfully.")

def book_appointment():
    pat_id = int(input("Enter Patient ID: "))
    doc_id = int(input("Enter Doctor ID: "))
    vdate = input("Enter Visit Date (YYYY-MM-DD): ")
    
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("INSERT INTO Patient_Doctor VALUES (%s, %s, %s)", (pat_id, doc_id, vdate))
    conn.commit()
    cur.close()
    conn.close()
    print("Appointment booked successfully.")

def view_records():
    conn = get_connection()
    cur = conn.cursor()
    cur.execute("""
        SELECT p.Patient_Name, d.Doctor_Name, d.Specialization, pd.Visit_Date
        FROM Patient p
        JOIN Patient_Doctor pd ON p.Patient_ID = pd.Patient_ID
        JOIN Doctor d ON pd.Doctor_ID = d.Doctor_ID
    """)
    records = cur.fetchall()
    print("\n--- Scheduled Appointments ---")
    print("Patient Name | Doctor Name | Specialization | Visit Date")
    for r in records:
        print(f"{r[0]} | {r[1]} | {r[2]} | {r[3]}")
    cur.close()
    conn.close()

def main():
    while True:
        print("\n=== HOSPITAL MANAGEMENT SYSTEM ===")
        print("1. Add Doctor")
        print("2. Register Patient")
        print("3. Book Appointment")
        print("4. View All Appointments")
        print("5. Exit")
        choice = input("Enter your choice (1-5): ")
        
        if choice == '1':
            add_doctor()
        elif choice == '2':
            add_patient()
        elif choice == '3':
            book_appointment()
        elif choice == '4':
            view_records()
        elif choice == '5':
            sys.exit()
        else:
            print("Invalid choice. Try again.")

if __name__ == '__main__':
    main()
