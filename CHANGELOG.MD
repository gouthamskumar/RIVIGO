# 📦 Changelog

All notable changes to this project will be documented in this file.

---

## [Unreleased]

### Added
- Initial changelog setup.
- (Add new features and changes here before the next release.)

---
## [v0.0.8] - 2025-10-02

### Added
- Added more pages for show bus info
- Integrated new changes with the backend

## [v0.0.7] - 2025-08-09

### Added
- MultiUser ticket Booking
- Added Passenger fields in ticket booking API

## [v0.0.6] - 2025-08-08

### Added
- Enabled JWT based token authentication
- Secured SeatBooking API's
- Enabled Login and Register Feature

## [v0.0.5] - 2025-08-03

### Added
- Made this into a SpringBoot application
- Exposed API's instead of Logging in the CLI
### Changed
- Added REST controllers for redirecting output
- Functions now output query in json format
- Made responses frontend Compatible
### Removed
- Old pom.xml for mvn setup

## [v0.0.4] - 2025-08-02

### Added
- Created Fat JAR Executable for portability
- Automated DB Generation along with build
- Professional file headers to all major Java and batch files (author, description, etc.)
- Refactored Java code to use instance-based DatabaseManager and QueryManager
- Enhanced QueryManager with improved query formatting and time calculations
- Added Timewrapper utility for time conversion and duration calculation
- Improved batch scripts for building, running, and database generation
- Updated README with Maven structure, build/test/run instructions, and usage details

### Changed
- Reformatted and cleaned up all Java files for readability and professionalism
- Centralized database connection logic in DatabaseManager
- QueryManager now throws on failed connection at construction
- All query methods now use a single connection instance

### Fixed
- Fixed all workspace errors and class reference issues
- Removed redundant connection checks in query methods

### Removed
- Unused or duplicate code and comments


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

