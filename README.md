# 🚍 Where is my Bus?

Real-time bus tracking and information system for Kerala commuters and transport operators.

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
│   │   └── bus_details.db            # Generated SQLite database
│   └── src/
│       ├── bus_details.sql           # SQL schema and data
│       └── generate_db.py            # Python script to generate DB
├── app/
│   ├── mvnw, mvnw.cmd                # Maven wrapper scripts
│   ├── pom.xml                       # Maven project file
│   ├── target/                       # Maven build output (jar, reports, etc.)
│   └── src/
│       ├── main/
│       │   └── java/
│       │       └── com/
│       │           └── whereismybus/
│       │               ├── App.java              # Java main entry point
│       │               └── utils/
│       │                   ├── DatabaseManager.java # Java DB manager
│       │                   └── Bus.java              # Java Bus class
│       ├── test/
│       │   └── java/                # Unit tests
│       └── integration-test/
│           └── java/                # Integration tests
├── scripts/
│   ├── GenerateDataBase.bat         # Batch file for DB generation
│   └── BuildApp.bat                # Batch file to launch the app (menu)
```

---

## 🚀 Getting Started
6. **Build and run the Java application:**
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
   - Or use the batch menu for all build/run options:
     ```sh
     cd scripts
     BuildApp.bat
     ```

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
3. **Install dependencies:**
   ```sh
   pip install -r requirements.txt
   ```
4. **Generate the database:**
   ```sh
   cd database/src
   python generate_db.py
   ```

   The database will be created at `database/generated/bus_details.db`.

5. **Run Java unit and integration tests:**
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
   - You can also use the batch menu for test options:
     ```sh
     cd scripts
     BuildApp.bat
     ```

---

## 🛠️ Usage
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
