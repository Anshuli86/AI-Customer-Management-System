# AI Customer Management System

A full-stack Java web application built using **JSP, Servlets, Hibernate, MySQL, and Maven**. The system allows administrators to manage customer records efficiently and includes an **AI-powered email generation** feature using the **Google Gemini API**.

---

## 📌 Features

- 🔐 Admin Login
- ➕ Add Customer
- 📋 View All Customers
- ✏️ Edit Customer
- 🗑️ Delete Customer
- 🔍 Search Customer by Name
- 🤖 AI Generated Customer Emails (Google Gemini API)
- 🎨 Responsive UI using Bootstrap 5

---

## 🛠️ Technologies Used

### Backend
- Java 17
- JSP
- Servlets
- Hibernate ORM
- Maven

### Frontend
- HTML
- CSS
- Bootstrap 5
- JavaScript

### Database
- MySQL

### AI Integration
- Google Gemini API
- OkHttp
- JSON Library

---

## 📂 Project Structure

```
CustomerManagementSystem
│
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com.customer
│   │   │       ├── ai
│   │   │       ├── config
│   │   │       ├── dao
│   │   │       ├── model
│   │   │       └── servlet
│   │   │
│   │   └── webapp
│   │       ├── WEB-INF
│   │       ├── addCustomer.jsp
│   │       ├── editCustomer.jsp
│   │       ├── viewCustomers.jsp
│   │       ├── login.jsp
│   │       ├── index.jsp
│   │       └── aiEmail.jsp
│
├── screenshots
├── pom.xml
└── README.md
```

---

## 📷 Screenshots

### Login Page

![Login](screenshots/login.png)

---

### Home Page

![Home](screenshots/home.png)

---

### Add Customer

![Add Customer](screenshots/add-customer.png)

---

### Customer List

![Customer List](screenshots/customer-list.png)

---

### Edit Customer

![Edit Customer](screenshots/edit-customer.png)

---

### AI Generated Email

![AI Email](screenshots/ai-email.png)

---

## ⚙️ Installation

### Clone Repository

```bash
git clone https://github.com/Anshuli86/AI-Customer-Management-System.git
```

### Import Project

Import the project into Eclipse as an Existing Maven Project.

### Configure Database

Create a MySQL database.

Update the database credentials inside:

```
HibernateUtil.java
```

### Configure Gemini API

Replace the API key inside:

```
AIService.java
```

with your own Google Gemini API Key.

### Run Project

- Apache Tomcat 10+
- Java 17
- Maven Project

Open your browser:

```
http://localhost:8080/CustomerManagementSystem
```

---

## 🤖 AI Email Generation

The application integrates with **Google Gemini API** to automatically generate professional emails for customers.

Available templates include:

- Welcome Email
- Promotional Email
- Follow-up Email

---

## 🚀 Future Enhancements

- Email Sending using JavaMail
- Customer Dashboard
- PDF Report Generation
- Export Customer Data to Excel
- User Roles & Authentication
- Analytics Dashboard

GitHub:
https://github.com/Anshuli86
