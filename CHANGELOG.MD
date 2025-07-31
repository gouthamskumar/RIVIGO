# 📦 Changelog

All notable changes to this project will be documented in this file.

---

## [Unreleased]

### Added
- Initial changelog setup.
- (Add new features and changes here before the next release.)

---

## [v0.0.3] - 2025-07-31

### Added
- Introduced Maven Dependency Management
- Added Mvn wrapper for cross platform compatibility
### Changed
- Changed the Name of LaunchApp.bat to BuildApp.bat
- Added more options in BuildApp such as Compile, Run, Test
- Extended Pipeline to verify the build
### Removed
- .jar files used to connect to the database

## [v0.0.2] - 2025-07-27

### Added
- app folder to embed java application
- introduced sql query
- added LaunchApp.bat to compile and test
### Changed
- Updated bus timings in `bus_details.sql`
- Removed the seperate column for time and embedded that into a single col
- changed 24H time format to 12H time format

### Removed
- Old temporary test files

## [v0.0.1] - 2025-07-27

### Added
- Bus database generation script (`generate_db.py`)
- `.gitlab-ci.yml` pipeline configuration

### Changed
- Updated bus timings in `bus_details.sql`

### Removed
- Old temporary test files

---

