#  Talabat API

## 📋 Overview
Talabat API is a **scalable and modular ASP.NET Core Web API** designed using **Onion Architecture** for better maintainability and flexibility. It provides **secure and efficient** management of orders, products, and payments with role-based authentication and integrated transaction handling.

## ✨ Features
- 🛒 **Order Management** – Create, update, and track orders seamlessly.
- 📦 **Product Management** – Manage products with CRUD operations.
- 💳 **Payment Integration** – Secure transaction processing.
- 🔐 **Role-Based Authentication** – User and admin role management.
- 🏗 **Onion Architecture** – Ensures separation of concerns and maintainability.
- 📡 **RESTful API** – Follows REST principles for scalability.

## 🛠 Technologies Used
- **ASP.NET Core Web API**
- **Entity Framework Core**
- **SQL Server**
- **JWT Authentication**
- **Repository & Unit of Work Pattern**
- **Onion Architecture**
- **Swagger for API Documentation**

## 🐳 Run with Docker 
This project is fully containerized using Docker and Docker Compose, offering a seamless setup experience.

### 🚀 DevOps Features
- **Containerization**: The API, SQL Server 2022, and Redis are all containerized.
- **Automated Database Restore**: The system automatically restores the Main and Identity databases from `.bak` files upon startup.
- **Environment Configuration**: Sensitive data (passwords, connection strings) is managed via a `.env` file (not committed to Git).
- **Health Checks**: The restore script ensures SQL Server is ready before attempting restoration.

### 🐳 Docker Setup Steps
1. **Prerequisites**: Ensure Docker and Docker Compose are installed.
2. **Prepare Backups**: Place your `.bak` files in the `backups/` folder:
3. **Configure Environment**: Create a `.env` file in the root directory (see `.env.example` if available, or use the provided template):
   ```env
   SA_PASSWORD= ...
   ACCEPT_EULA= ...
   DB_NAME_MAIN= ...
   DB_NAME_IDENTITY= ...
   ASPNETCORE_ENVIRONMENT= ...
   ```
4. **Run the Application**:
   ```sh
   docker-compose up --build
   ```
5. **Access the API**:
   - Swagger UI: [http://localhost:5000/swagger](http://localhost:5000/swagger)
   - API Root: [http://localhost:5000](http://localhost:5000)

## 📜 License
This project is licensed under the **MIT License**.

---

## 🎯 Conclusion
The **Talabat API** project demonstrates a robust, scalable, and secure backend solution for e-commerce applications. By leveraging **Clean Architecture**, **Docker**, and **DevOps best practices**, it ensures maintainability, ease of deployment, and high performance. Whether you are a developer looking to contribute or a DevOps engineer setting up the infrastructure, this project provides a solid foundation for building modern web APIs. 🚀
