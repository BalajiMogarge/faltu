import mysql.connector

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="password"
)
cursor = conn.cursor()

cursor.execute("CREATE DATABASE IF NOT EXISTS HospitalDB")
cursor.execute("USE HospitalDB")

cursor.execute("""
CREATE TABLE IF NOT EXISTS Patient_Directory (
    Patient_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(50),
    Age INT,
    Contact VARCHAR(15)
)
""")

cursor.execute("TRUNCATE TABLE Patient_Directory")

cursor.execute("INSERT INTO Patient_Directory VALUES (1, 'Rohan Verma', 30, '9876543210')")
cursor.execute("INSERT INTO Patient_Directory VALUES (2, 'Ananya Sen', 25, '9876543211')")
cursor.execute("INSERT INTO Patient_Directory VALUES (3, 'Karan Joshi', 40, '9876543212')")
conn.commit()

cursor.execute("UPDATE Patient_Directory SET Contact = '9998887770' WHERE Patient_ID = 1")
conn.commit()

cursor.execute("DELETE FROM Patient_Directory WHERE Patient_ID = 3")
conn.commit()

cursor.execute("SELECT * FROM Patient_Directory")
records = cursor.fetchall()

print("ID | Name | Age | Contact")
for row in records:
    print(f"{row[0]} | {row[1]} | {row[2]} | {row[3]}")

cursor.close()
conn.close()
