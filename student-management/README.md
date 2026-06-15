# Student Management App

Servlet + JSP + JDBC + MySQL + Docker

## Quick Start

```bash
# Build the WAR
mvn clean package

# Start everything
docker-compose up --build
```

Open http://localhost:8080

## Structure

| Layer       | Technology         |
|-------------|--------------------|
| View        | JSP + JSTL         |
| Controller  | Servlet            |
| DAO         | JDBC               |
| Database    | MySQL 8.0          |

## Endpoints

- `GET  /students`   - List all students
- `GET  /add`        - Show add form
- `POST /add`        - Create student
- `GET  /edit?id=X`  - Show edit form
- `POST /edit`       - Update student
- `GET  /delete?id=X`- Delete student
