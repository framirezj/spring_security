# Employee Directory Demo

Spring Boot application for managing a directory of employees.

## Overview

This project is a REST API for basic CRUD operations on an Employee Directory. It uses Spring Boot, Spring Security, Spring Data JPA, and a PostgreSQL database.

## Technologies Used

- **Java**: 25
- **Spring Boot**: 4.0.0
- **Spring Security**: For authentication and authorization.
- **Spring Data JPA**: For database interaction.
- **PostgreSQL**: Relational database.
- **Maven**: Dependency management and build tool.

## Getting Started

### Prerequisites

- Java Development Kit (JDK) 25 or later
- Maven
- PostgreSQL running locally on port `5432`

### Database Setup

The project includes SQL scripts to initialize the database structure and sample data.

1.  Navigate to the `sql-scripts` directory.
2.  Run the scripts in your PostgreSQL database (e.g., creating a database named `employee_directory`).
    - There are scripts for both plaintext and bcrypt password scenarios. Choose the appropriate set (e.g., `05-setup-spring-security-demo-database-bcrypt-postgresql.sql` for bcrypt support).

### Configuration

The application is configured via `src/main/resources/application.properties`.

Default database connection:

```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/employee_directory
spring.datasource.username=postgres
spring.datasource.password=postgres
```

Make sure your local PostgreSQL credentials match these, or update the file accordingly.

### running the Application

1.  Clone the repository.
2.  Build the project:
    ```bash
    mvn clean install
    ```
3.  Run the application:
    ```bash
    mvn spring-boot:run
    ```

## Usage

The application exposes REST endpoints for managing employees. Use a tool like Postman or curl to interact with the API.

- `GET /api/employees` - List all employees
- `GET /api/employees/{employeeId}` - Get a single employee
- `POST /api/employees` - Add a new employee
- `PUT /api/employees` - Update an employee
- `DELETE /api/employees/{employeeId}` - Delete an employee
