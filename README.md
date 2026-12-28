# Spring Boot service catalog on Azure (App Service + MySQL)

A small CRUD web app built with **Spring Boot** and deployed to **Microsoft Azure**: the app runs on **Azure App Service** and stores its data in **Azure Database for MySQL (Flexible Server)** over SSL.

The goal of the project was cloud deployment, not app complexity: provisioning the services, connecting them securely, deploying the build and checking that data persists in the cloud database.

![Service catalog dashboard](images/app_dashboard.png)

## What it does

- Lists the services stored in MySQL, with a total count and the last price added.
- Adds a new service (name and price) through a form; the record is saved with Spring Data JPA.
- Filters the list by name in the browser.

## Architecture

```mermaid
flowchart LR
    U[User browser] -->|HTTPS| A[Azure App Service<br/>Spring Boot 4 · Java 17]
    A -->|JDBC over SSL · port 3306| D[(Azure Database for MySQL<br/>Flexible Server)]
    W[MySQL Workbench] -.->|admin, allowed by firewall rule| D
```

| Layer | Technology |
|---|---|
| Backend | Java 17, Spring Boot 4, Spring MVC, Spring Data JPA (Hibernate), Lombok |
| Front end | Thymeleaf, Bootstrap 5 |
| Database | MySQL (Azure Database for MySQL Flexible Server) |
| Hosting | Azure App Service (Linux) |
| Build | Maven (wrapper included) |
| Tests | JUnit 5 with an in-memory H2 database |

## Cloud setup (summary)

1. Created a resource group and an **Azure Database for MySQL Flexible Server**, with SSL required.
2. Configured the server's **networking and firewall rules** so the App Service and the admin machine could connect.
3. Created the database and checked it from **MySQL Workbench**.
4. Created an **App Service** (Java 17) and deployed the Maven build.
5. Passed the database settings to the app as **App Service application settings** (environment variables), so no credentials live in the code.
6. Checked the deployment in the **Log stream** and by adding records from the live app.

![Data checked from MySQL Workbench](images/mysql_workbench.png)

## Configuration

The app reads its database connection from environment variables:

| Variable | Example | Purpose |
|---|---|---|
| `DB_HOST` | `myserver.mysql.database.azure.com` | MySQL host |
| `DB_PORT` | `3306` | MySQL port |
| `DB_NAME` | `db_servicios` | Database name |
| `DB_USERNAME` | `app` | Database user |
| `DB_PASSWORD` | *(secret)* | Database password |
| `DB_SSL` | `true` on Azure, `false` locally | Require SSL |
| `PORT` | `8080` | HTTP port (set by App Service) |

See `.env.example`. Real values are never committed.

## Run it locally

Requirements: Java 17 and Docker.

```bash
# 1. Start a local MySQL with sample data
docker compose up -d

# 2. Run the app (defaults match docker-compose; set DB_PASSWORD)
DB_PASSWORD=change-me ./mvnw spring-boot:run
# Windows PowerShell: $env:DB_PASSWORD="change-me"; .\mvnw spring-boot:run

# 3. Open http://localhost:8080
```

Run the tests (no MySQL needed):

```bash
./mvnw test
```

## Project structure

```
src/main/java/pe/cibertec/cloud5011/app/
├── AppServiciosTecnologicosApplication.java   # entry point
├── controller/ServicioController.java         # GET list, POST new service
├── model/Servicio.java                        # JPA entity (table "servicio")
└── repository/ServicioRepository.java         # Spring Data JPA repository
src/main/resources/
├── application.properties                     # config from environment variables
└── templates/servicios.html                   # Thymeleaf + Bootstrap dashboard
sql/seed.sql                                   # sample data for local MySQL
docker-compose.yml                             # local MySQL
```

## Notes

- Java class and table names are in Spanish (`Servicio`, `nombre`, `precio` = service, name, price), as in the original course project. The interface is in English.
- The dashboard screenshot is from a local run (Docker MySQL). The MySQL Workbench screenshot is from the original Azure deployment, with the sample data in Spanish.
- The Azure resources were created for a course and are no longer running, so there is no live link.

## Author

Christian Cabrera, Lima, Peru. Built as the final project of a Cloud Computing course (2026).
