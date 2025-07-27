-- Drop tables if they already exist
DROP TABLE IF EXISTS timing;
DROP TABLE IF EXISTS route;
DROP TABLE IF EXISTS bus;

-- Create Bus table
CREATE TABLE bus (
    bus_id TEXT PRIMARY KEY,
    bus_name TEXT NOT NULL
);

-- Create Route table
CREATE TABLE route (
    route_id INTEGER PRIMARY KEY AUTOINCREMENT,
    bus_id TEXT NOT NULL,
    station TEXT NOT NULL,
    stop_order INTEGER NOT NULL,
    FOREIGN KEY (bus_id) REFERENCES bus(bus_id)
);

-- Create Timing table
CREATE TABLE timing (
    timing_id INTEGER PRIMARY KEY AUTOINCREMENT,
    bus_id TEXT NOT NULL,
    station TEXT NOT NULL,
    arrival_time TEXT NOT NULL,
    FOREIGN KEY (bus_id) REFERENCES bus(bus_id)
);

-- Insert sample data
INSERT INTO bus (bus_id, bus_name) VALUES 
('B001', 'Kasargod Fast'),
('B002', 'Munnar Express'),
('B003', 'Kasargod Express'),
('B004', 'Thodupuzha Swift'),
('B005', 'Kottayam Minnal'),
('B006', 'Wayanad Superfast'),
('B007', 'Calicut Express'),
('B008', 'Wayanad Minnal'),
('B009', 'Kannur Express'),
('B010', 'Thampanoor Fast'),
('B011', 'Kollam Superfast'),
('B012', 'Varkala Express'),
('B013', 'Kottarakkara City Fast'),
('B014', 'Tvm Express'),
('B015', 'Varkala Super Swift'),
('B016', 'Sabarimala Fast'),
('B017', 'Kottayam Express'),
('B018', 'Thrissur Super Fast'),
('B019', 'Attingal Fast'),
('B020', 'Kottayam City Shuttle');


-- Routes for B001
INSERT INTO route (bus_id, station, stop_order) VALUES
('B001', 'Thiruvananthapuram Central', 1),
('B001', 'Varkala Outer', 2),
('B001', 'Kollam ', 3),
('B001', 'Chengannur ', 4),
('B001', 'Kottayam', 5),
('B001', 'Alappuzha', 6),
('B001', 'Ernakulam Town', 7),
('B001', 'Chalakkudi', 8),
('B001', 'Palakkad Town', 9),
('B001', 'Malappuram', 10),
('B001', 'Calicut', 11),
('B001', 'Thalassery', 12),
('B001', 'Kannur', 13),
('B001', 'Payyannur', 14),
('B001', 'Kasargod', 15);
-- Routes for B002
INSERT INTO route ( bus_id, station,stop_order) VALUES
('B002', 'Kollam Junction', 1),
('B002', 'Kottarakkara', 2),
('B002', 'Pathanamthitta', 3),
('B002', 'Changanassery', 4),
('B002', 'Kayamkulam', 5),
('B002', 'Alappuzha', 6),
('B002', 'Kottayam', 7),
('B002', 'Kattappana', 8),
('B002', 'Muvattupuzha', 9),
('B002', 'Kothamangalam', 10),
('B002', 'Munnar', 11);

--Routes for B003
INSERT INTO route ( bus_id, station,stop_order) VALUES
('B003', 'Varkala Outer ', 1),
('B003', 'Kollam', 2),
('B003', 'Kayamkulam', 3),
('B003', 'Alappuzha', 4),
('B003', 'Ernakulam', 5),
('B003', 'Guruvayoor', 6),
('B003', 'Ponnani', 7),
('B003', 'Calicut', 8),
('B003', 'Kottakkal', 9),
('B003', 'Kannur', 10),
('B003', 'Bekal', 11),
('B003', 'Kasargod', 12);

--Routes for B004
INSERT INTO route (bus_id, station,stop_order) VALUES
('B004', 'Kottarakkara', 1),
('B004', 'Sasthamkotta', 2),
('B004', 'Karungappalli', 3),
('B004', 'Kayamkulam', 4),
('B004', 'Kochi', 5),
('B004', 'Kodungalloor', 6),
('B004', 'Kothamangalam', 7),
('B004', 'Angamaly', 8),
('B004', 'Mavelikkara', 9),
('B004', 'Thodupuzha', 10);


--Routes for B005
INSERT INTO route (bus_id, station,stop_order) VALUES
('B005', 'Thiruvananthapuram Central', 1),
('B005', 'Kazhakkuttam', 2),
('B005', 'Attingal', 3),
('B005', 'Varkala Outer', 4),
('B005', 'Parippally', 5),
('B005', 'Kollam', 6),
('B005', 'Adoor', 7),
('B005', 'Thiruvalla', 8),
('B005', 'Ranni', 9),
('B005', 'Changanassery', 10),
('B005', 'Kottayam', 11);

--Routes for B006
INSERT INTO route (bus_id, station,stop_order) VALUES
('B006', 'Varkala Outer', 1),
('B006', 'Attingal', 2),
('B006', 'Kottiyam', 3),
('B006', 'Kollam', 4),
('B006', 'Adoor', 5),
('B006', 'Thiruvalla', 6),
('B006', 'Changanassery', 7),
('B006', 'Kottayam', 8),
('B006', 'Thodupuzha', 9),
('B006', 'Thrissur', 10),
('B006', 'Perninthalmanna', 11),
('B006', 'Mancheri', 12),
('B006', 'Malappuram', 13),
('B006', 'Karippur', 14),               
('B006', 'Wayanad', 15);


--Routes for B007
INSERT INTO route (bus_id, station,stop_order) VALUES
('B007', 'Pathanamthitta', 1),
('B007', 'Changanassery', 2),
('B007', 'Mavelikkara', 3),
('B007', 'Alappuzha', 4),
('B007', 'Kottayam', 5),
('B007', 'Kochi', 6),
('B007', 'Angamaly', 7),
('B007', 'Chalakkudi', 8),
('B007', 'Thrissur', 9),
('B007', 'Palakkad', 10),
('B007', 'Perinthalmanna', 11),
('B007', 'Mancheri', 12),
('B007', 'Nilambur', 13),
('B007', 'Calicut', 14);

--Routes for B008
iNSERT INTO route (bus_id, station,stop_order) VALUES
('B008', 'Kottayam', 1),
('B008', 'Kochi', 2),
('B008', 'Kodungalloor', 3),
('B008', 'Chalakkudi', 4),
('B008', 'Thrissur', 5),
('B008', 'Palakkad', 6),
('B008', 'Perinthalmanna', 7),
('B008', 'Manjeri', 8),
('B008', 'Malappuram', 9),
('B008', 'Wayanad', 10);

--Routes for B009
INSERT INTO route (bus_id, station,stop_order) VALUES
('B009', 'Thrissur', 1),
('B009', 'Palakkad', 2),
('B009', 'Perinthalmanna', 3),
('B009', 'Malappuram', 4),
('B009', 'Manjeri', 5),
('B009', 'Nilambur', 6),
('B009', 'Calicut', 7),
('B009', 'Wayanad', 8),
('B009', 'Thalassery', 9),
('B009', 'Kannur', 10);

--Routes for B010
INSERT INTO route (bus_id, station, stop_order) VALUES
('B010', 'Kasargod', 1),
('B010', 'Payyannur', 2),
('B010', 'Kannur', 3),
('B010', 'Thalassery', 4),
('B010', 'Calicut', 5),
('B010', 'Malappuram', 6),
('B010', 'Palakkad Town', 7),
('B010', 'Chalakkudi', 8),
('B010', 'Ernakulam Town', 9),
('B010', 'Alappuzha', 10),
('B010', 'Kottayam', 11),
('B010', 'Chengannur', 12),
('B010', 'Kollam Junction', 13),
('B010', 'Varkala Outer', 14),
('B010', 'Thiruvananthapuram Central', 15);



--Routes for B011
INSERT INTO route (bus_id, station, stop_order) VALUES
('B011', 'Munnar', 1),
('B011', 'Kothamangalam', 2),
('B011', 'Muvattupuzha', 3),
('B011', 'Kattappana', 4),
('B011', 'Kottayam', 5),
('B011', 'Alappuzha', 6),
('B011', 'Kayamkulam', 7),
('B011', 'Changanassery', 8),
('B011', 'Pathanamthitta', 9),
('B011', 'Kottarakkara', 10),
('B011', 'Kollam Junction', 11);

--Routes for B012
INSERT INTO route (bus_id, station, stop_order) VALUES
('B012', 'Kasargod', 1),
('B012', 'Bekal', 2),
('B012', 'Kannur', 3),
('B012', 'Kottakkal', 4),
('B012', 'Calicut', 5),
('B012', 'Ponnani', 6),
('B012', 'Guruvayoor', 7),
('B012', 'Ernakulam', 8),
('B012', 'Alappuzha', 9),
('B012', 'Kayamkulam', 10),
('B012', 'Kollam', 11),
('B012', 'Varkala Outer', 12);

--Routes for B013
INSERT INTO route (bus_id, station, stop_order) VALUES
('B013', 'Thodupuzha', 1),
('B013', 'Mavelikkara', 2),
('B013', 'Angamaly', 3),
('B013', 'Kothamangalam', 4),
('B013', 'Kodungalloor', 5),
('B013', 'Kochi', 6),
('B013', 'Kayamkulam', 7),
('B013', 'Karungappalli', 8),
('B013', 'Sasthamkotta', 9),
('B013', 'Kottarakkara', 10);
 
--Routes for B014
INSERT INTO route (bus_id, station, stop_order) VALUES
('B014', 'Kottayam', 1),
('B014', 'Changanassery', 2),
('B014', 'Ranni', 3),
('B014', 'Thiruvalla', 4),
('B014', 'Adoor', 5),
('B014', 'Kollam', 6),
('B014', 'Parippally', 7),
('B014', 'Varkala Outer', 8),
('B014', 'Attingal', 9),
('B014', 'Kazhakkuttam', 10),
('B014', 'Thiruvananthapuram Central', 11);

--Routes for B015
INSERT INTO route (bus_id, station, stop_order) VALUES
('B015', 'Wayanad', 1),
('B015', 'Karippur', 2),
('B015', 'Malappuram', 3),
('B015', 'Manjeri', 4),
('B015', 'Perninthalmanna', 5),
('B015', 'Thrissur', 6),
('B015', 'Thodupuzha', 7),
('B015', 'Kottayam', 8),
('B015', 'Changanassery', 9),
('B015', 'Thiruvalla', 10),
('B015', 'Adoor', 11),
('B015', 'Kollam', 12),
('B015', 'Kottiyam', 13),
('B015', 'Attingal', 14),
('B015', 'Varkala Outer', 15);

--Routes for B016
INSERT INTO route (bus_id, station, stop_order) VALUES
('B016', 'Calicut', 1),
('B016', 'Nilambur', 2),
('B016', 'Manjeri', 3),
('B016', 'Perinthalmanna', 4),
('B016', 'Palakkad', 5),
('B016', 'Thrissur', 6),
('B016', 'Chalakkudi', 7),
('B016', 'Angamaly', 8),
('B016', 'Kochi', 9),
('B016', 'Kottayam', 10),
('B016', 'Alappuzha', 11),
('B016', 'Mavelikkara', 12),
('B016', 'Changanassery', 13),
('B016', 'Pathanamthitta', 14);

--Routes for B017
INSERT INTO route (bus_id, station, stop_order) VALUES
('B017', 'Wayanad', 1),
('B017', 'Malappuram', 2),
('B017', 'Manjeri', 3),
('B017', 'Perinthalmanna', 4),
('B017', 'Palakkad', 5),
('B017', 'Thrissur', 6),
('B017', 'Chalakkudi', 7),
('B017', 'Kodungalloor', 8),
('B017', 'Kochi', 9),
('B017', 'Kottayam', 10);

--Routes for B018
INSERT INTO route (bus_id, station, stop_order) VALUES
('B018', 'Kannur', 1),
('B018', 'Thalassery', 2),
('B018', 'Wayanad', 3),
('B018', 'Calicut', 4),
('B018', 'Nilambur', 5),
('B018', 'Mancheri', 6),
('B018', 'Malappuram', 7),
('B018', 'Perinthalmanna', 8),
('B018', 'Palakkad', 9),
('B018', 'Thrissur', 10);

--Routes for B019
INSERT INTO route (bus_id, station, stop_order) VALUES
('B019', 'Idukki', 1),
('B019', 'Aluva', 2),
('B019', 'Ernakulam', 3),
('B019', 'Kottayam', 4),
('B019', 'Alappuzha', 5),
('B019', 'Changanassery', 6),
('B019', 'Chenganur', 7),
('B019', 'Pathanamthitta', 8),
('B019', 'Kollam', 9),
('B019', 'Attingal', 10);

--Routes for B020
INSERT INTO route(bus_id,station,stop_order) VALUES

('B020', 'Calicut', 1),
('B020', 'Karipur', 2),
('B020', 'Mancheri', 3),
('B020', 'Malappuram', 4),
('B020', 'Palakkad', 5),
('B020', 'Thrissur', 6),
('B020', 'Chalakkudi', 7),
('B020', 'Angamaly', 8),
('B020', 'Mavelikkara', 9),
('B020', 'Thodupuzha', 10),
('B020', 'Kottayam' , 11);





-- Timings for B001
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B001', 'Thiruvananthapuram Central', '06:00'),
('B001', 'Varkala Outer', '06:45'),
('B001', 'Kollam', '07:30'),
('B001', 'Chengannur', '08:15'),
('B001', 'Kottayam', '09:00'),
('B001', 'Alappuzha', '09:45'),
('B001', 'Ernakulam Town', '10:30'),
('B001', 'Chalakkudi', '11:15'),
('B001', 'Palakkad Town', '12:00'),
('B001', 'Malappuram', '12:45'),
('B001', 'Calicut', '13:30'),
('B001', 'Thalassery', '14:15'),
('B001', 'Kannur', '15:00'),
('B001', 'Payyannur', '15:45'),
('B001', 'Kasargod', '16:30');

-- Timings for B002
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B002', 'Kollam Junction', '07:00'),
('B002', 'Kottarakkara', '07:40'),
('B002', 'Pathanamthitta', '08:20'),
('B002', 'Changanassery', '09:00'),
('B002', 'Kayamkulam', '09:40'),
('B002', 'Alappuzha', '10:20'),
('B002', 'Kottayam', '11:00'),
('B002', 'Kattappana', '11:40'),
('B002', 'Muvattupuzha', '12:20'),
('B002', 'Kothamangalam', '13:00'),
('B002', 'Munnar', '13:40');

-- Timings for B003
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B003', 'Varkala Outer', '06:30'),
('B003', 'Kollam', '07:10'),
('B003', 'Kayamkulam', '07:50'),
('B003', 'Alappuzha', '08:30'),
('B003', 'Ernakulam', '09:10'),
('B003', 'Guruvayoor', '09:50'),
('B003', 'Ponnani', '10:30'),
('B003', 'Calicut', '11:10'),
('B003', 'Kottakkal', '11:50'),
('B003', 'Kannur', '12:30'),
('B003', 'Bekal', '13:10'),
('B003', 'Kasargod', '13:50');

-- Timings for B004
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B004', 'Kottarakkara', '05:45'),
('B004', 'Sasthamkotta', '06:20'),
('B004', 'Karungappalli', '06:55'),
('B004', 'Kayamkulam', '07:30'),
('B004', 'Kochi', '08:05'),
('B004', 'Kodungalloor', '08:40'),
('B004', 'Kothamangalam', '09:15'),
('B004', 'Angamaly', '09:50'),
('B004', 'Mavelikkara', '10:25'),
('B004', 'Thodupuzha', '11:00');

-- Timings for B005
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B005', 'Thiruvananthapuram Central', '06:15'),
('B005', 'Kazhakkuttam', '06:40'),
('B005', 'Attingal', '07:05'),
('B005', 'Varkala outer', '07:30'),
('B005', 'Parippally', '07:55'),
('B005', 'Kollam', '08:20'),
('B005', 'Adoor', '08:45'),
('B005', 'Thiruvalla', '09:10'),
('B005', 'Ranni', '09:35'),
('B005', 'Changanassery', '10:00'),
('B005', 'Kottayam', '10:25');

-- Timings for B006
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B006', 'Varkala outer', '05:50'),
('B006', 'Attingal', '06:20'),
('B006', 'Kottiyam', '06:50'),
('B006', 'Kollam', '07:20'),
('B006', 'Adoor', '07:50'),
('B006', 'Thiruvalla', '08:20'),
('B006', 'Changanassery', '08:50'),
('B006', 'Kottayam', '09:20'),
('B006', 'Thodupuzha', '09:50'),
('B006', 'Thrissur', '10:20'),
('B006', 'Perinthalmanna', '10:50'),
('B006', 'Mancheri', '11:20'),
('B006', 'Malappuram', '11:50'),
('B006', 'Karippur', '12:20'),
('B006', 'Wayanad', '12:50');

-- Timings for B007
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B007', 'Pathanamthitta', '06:10'),
('B007', 'Changanassery', '06:50'),
('B007', 'Mavelikkara', '07:30'),
('B007', 'Alappuzha', '08:10'),
('B007', 'Kottayam', '08:50'),
('B007', 'Kochi', '09:30'),
('B007', 'Angamaly', '10:10'),
('B007', 'Chalakkudi', '10:50'),
('B007', 'Thrissur', '11:30'),
('B007', 'Palakkad', '12:10'),
('B007', 'Perinthalmanna', '12:50'),
('B007', 'Mancheri', '13:30'),
('B007', 'Nilambur', '14:10'),
('B007', 'Calicut', '14:50');

-- Timings for B008
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B008', 'Kottayam', '07:00'),
('B008', 'Kochi', '07:40'),
('B008', 'Kodungalloor', '08:20'),
('B008', 'Chalakkudi', '09:00'),
('B008', 'Thrissur', '09:40'),
('B008', 'Palakkad', '10:20'),
('B008', 'Perinthalmanna', '11:00'),
('B008', 'Manjeri', '11:40'),
('B008', 'Malappuram', '12:20'),
('B008', 'Wayanad', '13:00');

-- Timings for B009
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B009', 'Thrissur', '06:30'),
('B009', 'Palakkad', '07:10'),
('B009', 'Perinthalmanna', '07:50'),
('B009', 'Malappuram', '08:30'),
('B009', 'Manjeri', '09:10'),
('B009', 'Nilambur', '09:50'),
('B009', 'Calicut', '10:30'),
('B009', 'Wayanad', '11:10'),
('B009', 'Thalassery', '11:50'),
('B009', 'Kannur', '12:30');

-- Timings for B010
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B010', 'Kasargod', '05:30'),
('B010', 'Payyannur', '06:10'),
('B010', 'Kannur', '06:50'),
('B010', 'Thalassery', '07:30'),
('B010', 'Calicut', '08:10'),
('B010', 'Malappuram', '08:50'),
('B010', 'Palakkad Town', '09:30'),
('B010', 'Chalakkudi', '10:10'),
('B010', 'Ernakulam Town', '10:50'),
('B010', 'Alappuzha', '11:30'),
('B010', 'Kottayam', '12:10'),
('B010', 'Chengannur', '12:50'),
('B010', 'Kollam Junction', '13:30'),
('B010', 'Varkala Outer', '14:10'),
('B010', 'Thiruvananthapuram Central', '14:50');

-- Timings for B011
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B011', 'Munnar', '06:00'),
('B011', 'Kothamangalam', '06:40'),
('B011', 'Muvattupuzha', '07:20'),
('B011', 'Kattappana', '08:00'),
('B011', 'Kottayam', '08:40'),
('B011', 'Alappuzha', '09:20'),
('B011', 'Kayamkulam', '10:00'),
('B011', 'Changanassery', '10:40'),
('B011', 'Pathanamthitta', '11:20'),
('B011', 'Kottarakkara', '12:00'),
('B011', 'Kollam Junction', '12:40');

-- Timings for B012
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B012', 'Kasargod', '07:00'),
('B012', 'Bekal', '07:40'),
('B012', 'Kannur', '08:20'),
('B012', 'Kottakkal', '09:00'),
('B012', 'Calicut', '09:40'),
('B012', 'Ponnani', '10:20'),
('B012', 'Guruvayoor', '11:00'),
('B012', 'Ernakulam', '11:40'),
('B012', 'Alappuzha', '12:20'),
('B012', 'Kayamkulam', '13:00'),
('B012', 'Kollam', '13:40'),
('B012', 'Varkala Outer', '14:20');

-- Timings for B013
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B013', 'Thodupuzha', '06:30'),
('B013', 'Mavelikkara', '07:10'),
('B013', 'Angamaly', '07:50'),
('B013', 'Kothamangalam', '08:30'),
('B013', 'Kodungalloor', '09:10'),
('B013', 'Kochi', '09:50'),
('B013', 'Kayamkulam', '10:30'),
('B013', 'Karungappalli', '11:10'),
('B013', 'Sasthamkotta', '11:50'),
('B013', 'Kottarakkara', '12:30');

-- Timings for B014
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B014', 'Kottayam', '07:15'),
('B014', 'Changanassery', '07:45'),
('B014', 'Ranni', '08:15'),
('B014', 'Thiruvalla', '08:45'),
('B014', 'Adoor', '09:15'),
('B014', 'Kollam', '09:45'),
('B014', 'Parippally', '10:15'),
('B014', 'Varkala Outer', '10:45'),
('B014', 'Attingal', '11:15'),
('B014', 'Kazhakkuttam', '11:45'),
('B014', 'Thiruvananthapuram Central', '12:15');

-- Timings for B015
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B015', 'Wayanad', '05:30'),
('B015', 'Karippur', '06:10'),
('B015', 'Malappuram', '06:50'),
('B015', 'Manjeri', '07:30'),
('B015', 'Perninthalmanna', '08:10'),
('B015', 'Thrissur', '08:50'),
('B015', 'Thodupuzha', '09:30'),
('B015', 'Kottayam', '10:10'),
('B015', 'Changanassery', '10:50'),
('B015', 'Thiruvalla', '11:30'),
('B015', 'Adoor', '12:10'),
('B015', 'Kollam', '12:50'),
('B015', 'Kottiyam', '13:30'),
('B015', 'Attingal', '14:10'),
('B015', 'Varkala Outer', '14:50');

-- Timings for B016
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B016', 'Calicut', '06:00'),
('B016', 'Nilambur', '06:40'),
('B016', 'Manjeri', '07:20'),
('B016', 'Perinthalmanna', '08:00'),
('B016', 'Palakkad', '08:40'),
('B016', 'Thrissur', '09:20'),
('B016', 'Chalakkudi', '10:00'),
('B016', 'Angamaly', '10:40'),
('B016', 'Kochi', '11:20'),
('B016', 'Kottayam', '12:00'),
('B016', 'Alappuzha', '12:40'),
('B016', 'Mavelikkara', '13:20'),
('B016', 'Changanassery', '14:00'),
('B016', 'Pathanamthitta', '14:40');

-- Timings for B017
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B017', 'Wayanad', '07:00'),
('B017', 'Malappuram', '07:40'),
('B017', 'Manjeri', '08:20'),
('B017', 'Perinthalmanna', '09:00'),
('B017', 'Palakkad', '09:40'),
('B017', 'Thrissur', '10:20'),
('B017', 'Chalakkudi', '11:00'),
('B017', 'Kodungalloor', '11:40'),
('B017', 'Kochi', '12:20'),
('B017', 'Kottayam', '13:00');

-- Timings for B018
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B018', 'Kannur', '06:30'),
('B018', 'Thalassery', '07:10'),
('B018', 'Wayanad', '07:50'),
('B018', 'Calicut', '08:30'),
('B018', 'Nilambur', '09:10'),
('B018', 'Mancheri', '09:50'),
('B018', 'Malappuram', '10:30'),
('B018', 'Perinthalmanna', '11:10'),
('B018', 'Palakkad', '11:50'),
('B018', 'Thrissur', '12:30');

-- Timings for B019
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B019', 'Idukki', '05:45'),
('B019', 'Aluva', '06:25'),
('B019', 'Ernakulam', '07:05'),
('B019', 'Kottayam', '07:45'),
('B019', 'Alappuzha', '08:25'),
('B019', 'Changanassery', '09:05'),
('B019', 'Chenganur', '09:45'),
('B019', 'Pathanamthitta', '10:25'),
('B019', 'Kollam', '11:05'),
('B019', 'Attingal', '11:45');

-- Timings for B020
INSERT INTO timing (bus_id, station, arrival_time) VALUES
('B020', 'Calicut', '06:00'),
('B020', 'Karipur', '06:40'),
('B020', 'Mancheri', '07:20'),
('B020', 'Malappuram', '08:00'),
('B020', 'Palakkad', '08:40'),
('B020', 'Thrissur', '09:20'),
('B020', 'Chalakkudi', '10:00'),
('B020', 'Angamaly', '10:40'),
('B020', 'Mavelikkara', '11:20'),
('B020', 'Thodupuzha', '12:00'),
('B020', 'Kottayam', '12:40');
