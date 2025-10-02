# 🚍 Where is my Bus?

Real-time bus tracking and information system for Kerala commuters and transport operators.
- http://localhost:8080

---

## 📖 Overview

**Where is my Bus?** is a project designed to help users track buses in real time, view schedules, and get live updates on arrivals and departures. The goal is to make public transport more accessible, predictable, and user-friendly for Kerala's districts.

---

## ✨ Features

- Live bus location tracking (planned)
- Search for buses by route or stop
- View estimated arrival and departure times
- Simple, intuitive interface
- Data stored in SQLite for easy management
- Python backend for data processing and database generation

---



## 🗂️ Project Structure

```
where-is-my-bus/
├── CHANGELOG.MD                  # Project changelog
├── README.md                     # Project documentation
├── VERSION                       # Project version info
├── requirements.txt              # Python dependencies
├── database/
│   ├── bin/
│   │   └── sqlite/
│   │       ├── sqlite3.exe           # SQLite binary (Windows)
│   │       ├── sqldiff.exe           # SQLite diff tool
│   │       ├── sqlite3_analyzer.exe  # SQLite analyzer
│   │       └── sqlite3_rsync.exe     # SQLite rsync tool
│   ├── generated/
│   │   └── bus_details.db            # Generated SQLite database (copied to Java resources)
│   └── src/
│       ├── bus_details.sql           # SQL schema and data
│       └── generate_db.py            # Python script to generate and copy DB
├── app/
│   ├── mvnw, mvnw.cmd                # Maven wrapper scripts
│   ├── pom.xml                       # Maven project file
│   ├── target/                       # Maven build output (jar, reports, etc.)
│   └── src/
│       ├── main/
│       │   ├── java/
│       │   │   └── com/
│       │   │       └── whereismybus/
│       │   │           ├── App.java                  # Java main entry point
│       │   │           ├── auth/
│       │   │           │   ├── CustomUserDetailsService.java
│       │   │           │   ├── JwtAuthenticationFilter.java
│       │   │           │   └── JwtUtils.java
│       │   │           ├── controller/
│       │   │           │   ├── AuthController.java
│       │   │           │   ├── BusController.java
│       │   │           │   └── SeatBookingController.java
│       │   │           ├── model/
│       │   │           │   ├── Login.java
│       │   │           │   ├── SeatBooking.java
│       │   │           │   ├── Ticket.java
│       │   │           │   └── User.java
│       │   │           ├── security/
│       │   │           │   └── SecurityConfiguration.java
│       │   │           └── utils/
│       │   │               ├── DatabaseManager.java
│       │   │               ├── QueryManager.java
│       │   │               ├── Timewrapper.java
│       │   │               └── Bus.java
│       │   └── resources/
│       │       ├── application.properties              # Application configuration
│       │       └── database/
│       │           └── bus_details.db                  # DB copied for Java app
│       ├── test/
│       │   └── java/
│       │       └── com/
│       │           └── whereismybus/
│       │               ├── AppTest.java                # Unit tests for App
│       │               └── utils/
│       │                   └── BusTest.java            # Unit tests for Bus
│       └── integration-test/
│           └── java/
│               └── com/
│                   └── whereismybus/
│                       └── utils/
│                           └── AddNumbersIT.java       # Integration test example
├── scripts/
│   ├── GenerateDataBase.bat         # Batch file for DB generation
│   └── BuildApp.bat                 # Batch file to build, test, and run the app (menu)..

## 🚀 Getting Started

1. **Clone the repository:**
   ```sh
   git clone https://gitlab.com/viveksuniloffice-group/where-is-my-bus.git
   cd where-is-my-bus
   ```

2. **Set up Python environment:**
   - Make sure you have Python 3.11 installed
   - (Optional) Create a virtual environment:
     ```sh
     python -m venv venv
     venv\Scripts\activate  # On Windows
     ```
3. **Install Python dependencies:**
   ```sh
   pip install -r requirements.txt
   ```
4. **Generate the database:**
   ```sh
   cd database/src
   python generate_db.py
   ```
   - The database will be created at `database/generated/bus_details.db` and copied to the Java resources directory.

5. **Build, test, and run the Java application:**
   - To build (compile) the Java app:
     ```sh
     cd app
     mvnw.cmd clean compile
     ```
   - To build and run the app in one step:
     ```sh
     cd app
     mvnw.cmd clean compile exec:java
     ```
   - To run all unit tests:
     ```sh
     cd app
     mvnw.cmd test
     ```
   - To run integration tests (those ending with `IT.java`):
     ```sh
     cd app
     mvnw.cmd verify
     ```
   - Or use the batch menu for all build, test, and run options:
     ```sh
     cd scripts
     BuildApp.bat
     ```

---

## API DOCUMENTATION
- http://localhost:8080/swagger-ui/index.html

## 🛠️ Usage
- http://localhost:8080/api/bus/all 
- http://localhost:8080/api/bus/route/B002
- http://localhost:8080/api/bus/between?source=Kollam&destination=Kottayam
- http://localhost:8080/api/bus/station/kottayam
- http://localhost:8080/api/auth/register
- http://localhost:8080/api/auth/login
- http://localhost:8080/api/seat/availability  {protected}
- http://localhost:8080/api/seat/book {protected}
- Use the Java batch menu (`BuildApp.bat`) for building, running, and testing the app.
- Run all Java unit tests with `mvnw.cmd test` and integration tests with `mvnw.cmd verify` from the `app` directory.
+- Use the Java batch menu (`BuildApp.bat`) for building, compiling, running, and testing the app.
+- Build (compile) the Java app with `mvnw.cmd clean compile` from the `app` directory.
+- Run the app with `mvnw.cmd exec:java` or build and run in one step with `mvnw.cmd clean compile exec:java`.
+- Run all Java unit tests with `mvnw.cmd test` and integration tests with `mvnw.cmd verify` from the `app` directory.

- Use the generated `bus_details.db` SQLite database for backend queries or app development.
- Use the Java batch menu (`BuildApp.bat`) for building, running, and testing the app.
- Run all Java unit tests with `mvnw.cmd test` and integration tests with `mvnw.cmd verify` from the `app` directory.
- Extend the backend to add APIs or a web interface as needed.
- Modify `bus_details.sql` and re-run `generate_db.py` to update the database.
- Refer to `CHANGELOG.MD` for project updates and `VERSION` for version info.
- All Python dependencies are listed in `requirements.txt`.

---

## 🗺️ Roadmap

- [ ] Add REST API for bus queries (Java backend)
- [ ] Build a web dashboard for live tracking
- [ ] Integrate with real-time GPS data
- [ ] User authentication for operators
- [ ] Mobile app support
- [ ] Add CI/CD pipeline for automated builds and tests

---

## 🤝 Contributing

Contributions are welcome! Please fork the repo, create a branch, and submit a merge request.

---

## 📄 License

This project is open source and available under the MIT License.
