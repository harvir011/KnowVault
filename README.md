# KnowVault — Smart Knowledge & Learning Workspace

<p align="center">
  <strong>Collect. Connect. Practice. Grow.</strong><br>
  A Java 21 + MySQL study workspace with a responsive web interface.
</p>

#harvir 

<p align="center">
  <img alt="Java 21" src="https://img.shields.io/badge/Java-21-ED8B00?logo=openjdk&logoColor=white">
  <img alt="MySQL 8" src="https://img.shields.io/badge/MySQL-8-4479A1?logo=mysql&logoColor=white">
  <img alt="Frontend" src="https://img.shields.io/badge/Frontend-HTML%20%7C%20CSS%20%7C%20JavaScript-E34F26">
  <img alt="Build" src="https://img.shields.io/badge/Build-Maven-C71A36?logo=apachemaven&logoColor=white">
  <img alt="License" src="https://img.shields.io/badge/Project-Academic%20Project-8A6DB1">
</p>

KnowVault brings study resources, notes, tasks, flashcards, quizzes, and learning analytics into one organized workspace. A lightweight Java HTTP server serves the frontend and JSON API locally; JDBC connects the application to MySQL so records remain available after restarting the application.

> **Project type:** Academic desktop-launchable web application. The application runs locally on your computer and opens in your browser; it is not a public hosted service.

## Screenshots

### Landing page

The editorial-style landing page introduces the KnowVault workspace and its learning workflow.

![KnowVault landing page](screenshots/landing-page.png)

### Feature overview

![KnowVault feature overview](screenshots/feature-overview.png)

### Responsive mobile layout

![KnowVault mobile landing page](screenshots/mobile-landing.png)

*These screenshots are captured from the project's shipped HTML and CSS frontend. The interactive workspace and database-backed pages are available after completing the setup and starting the local Java server.*

## Features

| Area | Capabilities |
|---|---|
| **Dashboard** | Study overview, recent activity, weekly chart, and database-backed analytics |
| **Knowledge Library** | Save resources and bookmarks; add URL, type, subject, category, collection, tags, favorite status, and progress; search, filter, sort, and switch grid/list views |
| **Notes** | Create, edit, delete, pin, search, filter, sort, and organize notes with tags |
| **Study Planner** | Create tasks with priorities and deadlines, mark tasks complete, and view the priority queue |
| **Flashcards** | Create and review cards with an animated flip interaction |
| **Quiz Studio** | Create multiple-choice questions, submit answers, and track correct/incorrect attempts and scores |
| **Analytics** | Review progress and activity calculated from stored records |
| **Java Concepts Lab** | Run demonstrations for collections, threading, synchronization, producer-consumer, executors, JDBC metadata, Stream API, and file operations |
| **Organization** | Manage subjects, categories, and collections |
| **Import / Export** | Import CSV data and export notes/resources as CSV or TXT |

## Technology stack

- **Backend:** Java 21, built-in `com.sun.net.httpserver.HttpServer`, JDBC
- **Database:** MySQL 8 Community Server
- **Frontend:** HTML5, CSS3, vanilla JavaScript
- **Frontend libraries:** Three.js for the landing-page particle scene, Chart.js for charts, Lucide for icons
- **Build:** Maven with the included Maven Wrapper
- **Testing:** JUnit 5 and H2 in MySQL compatibility mode for isolated integration tests

Frontend libraries are bundled locally under `src/main/resources/web/vendor/`; their license notices are in `licenses/`. Google Fonts are optional; system font fallbacks are provided.

## Requirements

- JDK 21
- MySQL 8 Community Server
- MySQL Workbench (recommended for running the SQL setup script)
- Windows: Command Prompt or PowerShell; Linux/macOS: a terminal
- A modern browser. WebGL improves the 3D landing-page effect; the rest of the application does not depend on it.

Maven does not need to be installed separately when using the included Maven Wrapper.

## Installation and setup

### 1. Get the project

```bash
git clone https://github.com/harvir011/KnowVault.git
cd KnowVault
```

Alternatively, download the repository ZIP and extract it.

### 2. Create the database

1. Start the MySQL Server service.
2. Open MySQL Workbench and connect to your local MySQL server as an administrator.
3. Open `database.sql` using **File → Open SQL Script**.
4. Execute the script using the lightning-bolt button. It creates the `knowvault` database, tables, indexes, foreign keys, and sample data.

Create a dedicated local database user. Replace the example password with a strong password of your choice:

```sql
CREATE USER IF NOT EXISTS 'knowvault'@'localhost'
IDENTIFIED BY 'change-me';

GRANT SELECT, INSERT, UPDATE, DELETE
ON knowvault.* TO 'knowvault'@'localhost';
```

### 3. Configure the database connection

Copy `config.example.properties` to a new file named `config.properties` in the project root.

Update the values to match your local MySQL setup:

```properties
db.url=jdbc:mysql://localhost:3306/knowvault?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
db.user=knowvault
db.password=your_mysql_password
server.port=8080
```

`config.properties` is intentionally excluded from Git. **Do not commit your real database password.** The application also supports the environment variables `KNOWVAULT_DB_URL`, `KNOWVAULT_DB_USER`, `KNOWVAULT_DB_PASSWORD`, and `KNOWVAULT_PORT`.

### 4. Run KnowVault

**Windows** — from the project root, double-click `KnowVault-Desktop.bat` or run:

```bat
run.bat
```

**Linux/macOS**:

```bash
chmod +x run.sh
./run.sh
```

The included `dist/KnowVault.jar` is packaged with its runtime dependencies. The launcher starts the Java server; open the following address if the browser does not open automatically:

[http://localhost:8080](http://localhost:8080)

Keep the server process running while using KnowVault. Stop it with `Ctrl+C` in the terminal.

### Demo account

| Field | Demo value |
|---|---|
| Email | `demo@knowvault.local` |
| Password | `KnowVault@123` |

The demo account is intended for a local academic demonstration only. Do not reuse its credentials for a public deployment.

## Build and test

Run these commands from the project root.

**Windows:**

```bat
mvnw.cmd clean test
mvnw.cmd package
```

**Linux/macOS:**

```bash
./mvnw clean test
./mvnw package
```

The test suite uses an isolated in-memory H2 database in MySQL compatibility mode; it does not overwrite the configured MySQL database. The current test suite covers CRUD/search/sorting/tags, notes and tasks, analytics and file operations, concurrency demonstrations, authentication, HTTP routes, and static frontend assets.

To rebuild the distributable JAR, run the package command. Maven creates:

```text
target/knowvault-final-1.0.0-jar-with-dependencies.jar
```

Copy that file to `dist/KnowVault.jar` if you want the desktop launcher to use the newly built version.

Optional frontend syntax check (requires Node.js):

```bash
node --check src/main/resources/web/app.js
```

## Architecture

```mermaid
flowchart LR
    Browser[HTML / CSS / JavaScript] -->|HTTP + JSON| Server[Java HTTP Server\nApp.java]
    Server --> Auth[AuthService]
    Server --> DAO[JdbcDao + TableSpec]
    Server --> Services[Analytics / Study / File / Lab]
    Services --> DAO
    DAO --> DB[Database.java / JDBC]
    DB --> MySQL[(MySQL 8)]
```

The frontend communicates with the Java backend through JSON endpoints. It does not execute SQL. The backend validates requests and delegates database operations to the JDBC data-access layer. SQL values are passed through prepared statements; table and field definitions are restricted to the application's predefined specifications. Create/update operations use transactions for related row and tag changes.

The server binds to `127.0.0.1` and is intended for local use. The demo session token is held in memory, so users need to sign in again after a server restart; persistent study records remain in MySQL.

## Project structure

```text
KnowVault/
├── .mvn/wrapper/                 Maven Wrapper configuration
├── dist/KnowVault.jar            Runnable application JAR
├── licenses/                     Third-party library license notices
├── src/
│   ├── main/
│   │   ├── java/com/knowvault/
│   │   │   ├── App.java           HTTP server and API routes
│   │   │   ├── database/          JDBC connection management
│   │   │   ├── exception/         Domain validation exceptions
│   │   │   ├── model/             Knowledge-item model classes
│   │   │   ├── repository/        DAO and table specifications
│   │   │   ├── service/           Authentication, analytics, study, files, lab
│   │   │   └── util/              Utility classes
│   │   └── resources/web/         HTML, CSS, JavaScript, bundled libraries
│   └── test/java/                 JUnit tests
├── database.sql                   MySQL schema and sample data
├── config.example.properties     Configuration template
├── ARCHITECTURE.md                Architecture, ER diagram, API overview
├── SYLLABUS_MAPPING.md            Academic concept mapping
├── TESTING.md                     Test evidence and manual checklist
├── VIVA_QUESTIONS.md               Viva preparation questions
├── run.bat                         Windows launcher
├── run.sh                          Linux/macOS launcher
└── KnowVault-Desktop.bat           Desktop browser launcher
```

## Documentation

- [Architecture and data flow](ARCHITECTURE.md) — components, ER diagram, use cases, and API routes.
- [Syllabus mapping](SYLLABUS_MAPPING.md) — mapping of project implementation to course concepts.
- [Testing and evidence](TESTING.md) — automated test coverage, test commands, and manual verification checklist.
- [Viva questions](VIVA_QUESTIONS.md) — project and Java concept questions for evaluation.
- [Database schema](database.sql) — database creation script and sample records.

## CSV import format

CSV imports must include a header row.

- **Resources:** `title,description,url,kind`
- **Notes:** `title,content`

Exports include the database columns. Importing an exported file creates new records from the supported fields; it does not overwrite existing records.

## Known limitations and security notes

- This is a local academic project, not a hardened public multi-user service.
- The server listens on `127.0.0.1`; remote machines cannot access it by default.
- The demo credentials are for local evaluation only.
- A server restart clears the in-memory login session, so sign in again. MySQL records persist.
- The automated integration tests use H2 compatibility mode. Confirm the setup against your installed MySQL 8 server when configuring the project locally.
- The landing-page particle effect depends on browser WebGL support and available graphics performance.

## Credits

KnowVault uses Three.js, Chart.js, and Lucide. Their license notices are included in the [`licenses/`](licenses/) directory.

---

<p align="center"><strong>KnowVault — Your learning, beautifully organized.</strong></p>
