# 🚌 Bus Reservation Database System

## 📌 Project Overview

This project is a **relational database system** designed to manage bus reservations efficiently.
It simulates a real-world booking system where users can search routes, select seats, and make bookings while maintaining **data integrity and consistency**.

---

## 🚀 Features

- 👤 User Management (Register/Login data handling)
- 🛣️ Route Management (Source → Destination with fare)
- 🚌 Bus Management (Bus details mapped to routes)
- 💺 Seat Management (Seat allocation & availability tracking)
- 🎟️ Booking System (Seat booking & cancellation)
- 🔒 Data Integrity using constraints & relationships
- ⚡ Transaction handling to prevent double booking

---

## 🧱 Database Design

### 📊 Tables Included

- **Users**
- **Routes**
- **Buses**
- **Seats**
- **Bookings**

### 🔗 Relationships

- One User → Many Bookings
- One Route → Many Buses
- One Bus → Many Seats
- One Seat → One Booking

---

## 🧠 Key Concepts Used

- **Normalization (3NF)**
- **Primary & Foreign Keys**
- **Constraints (NOT NULL, UNIQUE, CHECK)**
- **Joins (INNER JOIN)**
- **Transactions (COMMIT, ROLLBACK)**
- **Indexing for performance optimization**

---

## 🛠️ Tech Stack

- SQL (MySQL)
- Visual Studio Code (SQLTools Extension)

---

## 📁 Project Structure

```
bus-reservation-db-system/
│
├── 1_schema.sql
├── 2_constraints.sql
├── 3_insert_data.sql
├── 4_queries.sql
├── 5_transactions.sql
├── 6_procedures.sql
├── 7_triggers.sql
├── indexes.sql
├── ER_diagram.png
└── README.md
```

---

## ▶️ How to Run

1. Open SQL editor (VS Code or MySQL Workbench)
2. Run files in order:
   - `1_schema.sql`
   - `2_constraints.sql`
   - `3_insert_data.sql`
   - `4_queries.sql`
   - `5_transactions.sql`

3. Test procedures and triggers

---

## 🔍 Sample Query

```sql
SELECT u.name, r.source, r.destination, s.seat_number
FROM Bookings b
JOIN Users u ON b.user_id = u.user_id
JOIN Routes r ON b.route_id = r.route_id
JOIN Seats s ON b.seat_id = s.seat_id;
```

---

## 🔐 Transaction Example

```sql
START TRANSACTION;

SELECT * FROM Seats WHERE seat_id = 1 FOR UPDATE;

UPDATE Seats SET status = 'Booked' WHERE seat_id = 1;

INSERT INTO Bookings (user_id, seat_id, route_id)
VALUES (1, 1, 1);

COMMIT;
```

---

## 🎯 Learning Outcomes

- Designed a normalized relational database
- Implemented real-world constraints
- Prevented data inconsistency using transactions
- Improved query performance using indexing

---

## 📌 Future Enhancements

- Integration with backend (Django / Node.js)
- API development
- Frontend UI (React)
- Payment gateway integration

---

## 👨‍💻 Author

**Charan Teja**

---

## ⭐ Acknowledgment

This project was built as part of learning **SQL database design and real-world system modeling**.
