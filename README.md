# 🎬 CineBook – Movie Ticket Booking System

CineBook is a web-based Movie Ticket Booking System developed using **Java, JDBC, Servlets, JSP, and MySQL**. It allows customers to browse movies, view available shows, select seats, book tickets, and manage their bookings.

The application also provides an Admin module to manage movies, theatres, shows, and customer bookings.

## 🚀 Technologies Used

- **Backend:** Java, JDBC, Servlets
- **Frontend:** JSP, HTML, CSS
- **Database:** MySQL
- **Server:** Apache Tomcat 10.1
- **IDE:** Eclipse
- **Password Security:** BCrypt

## ✨ Features

### 👤 Customer Module
- Customer registration and login
- Browse available movies
- View movie shows and theatre details
- Select seats from the available seat layout
- Book multiple seats
- View booking history
- Cancel booked tickets
- Cancelled seats become available for booking again

### 🔐 Admin Module
- Admin login and dashboard
- Add, view, update, and delete movies
- Add, view, update, and delete theatres
- Add, view, update, and delete shows
- View all customer bookings
- Monitor booking status

## 📸 Application Screenshots

### Login Page
<img width="1910" height="897" alt="Screenshot 2026-12-03 214953" src="https://github.com/user-attachments/assets/a6197efd-2286-403a-b9aa-6c752209e4b9" />

### Customer Dashboard
<img width="1912" height="896" alt="Screenshot 2026-12-03 215351" src="https://github.com/user-attachments/assets/3ad63bb6-c4ab-4600-80ca-903470d2019f" />

### Admin Dashboard
<img width="1910" height="896" alt="Screenshot 2026-12-03 215728" src="https://github.com/user-attachments/assets/d2789cb9-6e64-4f28-a82f-ac44968a8a8a" />

### Seat Selection
<img width="1892" height="888" alt="Screenshot 2026-12-03 215545" src="https://github.com/user-attachments/assets/6389cea5-19cb-41c2-ae1e-605f9eb21f43" />

### My Bookings
<img width="1892" height="891" alt="Screenshot 2026-12-03 215628" src="https://github.com/user-attachments/assets/24fe40a2-b830-4717-a93d-ac66d8bed4f6" />


## 🗄️ Database Design

The project uses MySQL with five main tables:

| Table | Description |
|---|---|
| `users` | Stores customer and admin details |
| `movies` | Stores movie information |
| `theatres` | Stores theatre details |
| `shows` | Stores movie show schedules and ticket prices |
| `bookings` | Stores individual seat booking records |

Foreign key relationships are used to connect users, movies, theatres, shows, and bookings.

## 📂 Project Structure

```text
Movie_Booking_System/
│
├── src/
│   └── com/
│       ├── model/
│       ├── dao/
│       ├── dao/impl/
│       ├── servlet/
│       └── util/
│
├── WebContent/
│   ├── photos/
│   ├── WEB-INF/
│   ├── *.jsp
│   └── *.css
│
└── .gitignore
```

## ⚙️ How to Run the Project

1. Clone the repository:

   ```bash
   git clone https://github.com/meghanaanisetty30/Cine_Book.git
   ```

2. Import the project into Eclipse as a Dynamic Web Project.

3. Create a MySQL database named `movie_booking`.

4. Create the five database tables and their relationships.

5. Configure your MySQL username and password in `DBConnection.java`.

6. Add the required MySQL Connector/J and jBCrypt libraries.

7. Configure Apache Tomcat 10.1 in Eclipse.

8. Run the project on the server.

9. Open the application:

   ```text
   http://localhost:8081/Movie_Booking_System/
   ```

## 🔒 Security

- Passwords are hashed using BCrypt.
- Session-based authentication is implemented.
- Admin-only pages are protected using authentication filters.
- Customer and Admin functionalities are separated based on user roles.

## 👩‍💻 Developer

**Meghana Anisetty**

GitHub: [meghanaanisetty30](https://github.com/meghanaanisetty30)

Project Repository: [Cine_Book](https://github.com/meghanaanisetty30/Cine_Book)

---

⭐ If you find this project interesting, feel free to explore the repository!
