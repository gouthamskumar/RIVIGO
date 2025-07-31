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
├── README.md                      # Project documentation
├── VERSION                        # Project version info
├── requirements.txt               # Python dependencies
├── database/
│   ├── bin/
│   │   └── sqlite/
│   │       ├── sqlite3.exe        # SQLite binary (Windows)
│   │       ├── sqldiff.exe        # SQLite diff tool
│   │       ├── sqlite3_analyzer.exe # SQLite analyzer
│   │       └── sqlite3_rsync.exe  # SQLite rsync tool
│   ├── generated/
│   │   └── bus_details.db         # Generated SQLite database
│   └── src/
│       ├── bus_details.sql        # SQL schema and data
│       └── generate_db.py         # Python script to generate DB
├── app/
│   ├── generated/                 # Compiled Java classes
│   ├── lib/                       # Java dependencies (JARs)
│   └── src/
│       ├── Main.java              # Java main entry point
│       ├── DatabaseManager.java   # Java DB manager
│       └── Bus.java               # Java Bus class
├── scripts/
│   ├── GenerateDataBase.bat       # Batch file for DB generation
│   └── LaunchApp.bat              # Batch file to launch the app
```

---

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

---

## 🛠️ Usage

- Use the generated `bus_details.db` SQLite database for backend queries or app development.
- Use the Java batch menu (`LaunchApp.bat`) for building, running, and testing the app.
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
