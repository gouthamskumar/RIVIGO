-- Drop tables if they already exist
DROP TABLE IF EXISTS route;
DROP TABLE IF EXISTS bus;
DROP TABLE IF EXISTS seat_booking;

-- Create Bus table
CREATE TABLE bus (
    BUS_ID TEXT PRIMARY KEY,
    BUS_NAME TEXT NOT NULL
);

-- Create Route table
CREATE TABLE route (
    BUS_ID TEXT NOT NULL,
    STATION TEXT NOT NULL,
    STOP_ORDER INTEGER NOT NULL,
    ARRIVAL_TIME TEXT NOT NULL,
    DISTANCE TEXT NOT NULL,
    PRIMARY KEY (BUS_ID, STATION),
    FOREIGN KEY (BUS_ID) REFERENCES bus(BUS_ID)
);

-- Create Registered Users table
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT UNIQUE NOT NULL,
    password TEXT NOT NULL,
    email TEXT NOT NULL,
    phoneNumber TEXT UNIQUE NOT NULL
);

-- Create seat_booking table
CREATE TABLE seat_booking (
    TICKET_ID TEXT NOT NULL,
    GROUP_ID TEXT NOT NULL, 
    BUS_ID TEXT NOT NULL,
    SEAT_NUMBER TEXT NOT NULL,
    JOURNEY_DATE TEXT NOT NULL,
    SOURCE_STATION TEXT NOT NULL,
    DESTINATION_STATION TEXT NOT NULL,
    USER_ID TEXT,
    BOOKED_TIME TEXT DEFAULT CURRENT_TIMESTAMP,
    FARE REAL NOT NULL,
    PASSENGER_NAME TEXT NOT NULL,
    GENDER TEXT NOT NULL,
    AGE REAL NOT NULL,
    IS_OCCUPIED BOOLEAN NOT NULL DEFAULT 1,

    CONSTRAINT UNIQUE_SEAT UNIQUE (BUS_ID, SEAT_NUMBER, JOURNEY_DATE, SOURCE_STATION, DESTINATION_STATION),
    FOREIGN KEY (BUS_ID) REFERENCES bus(BUS_ID)
);


-- Insert sample data
INSERT INTO bus (BUS_ID, BUS_NAME) VALUES 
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
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B001', 'Thiruvananthapuram', 1, '06:00 AM', 0),
('B001', 'Varkala', 2, '06:45 AM', 41),
('B001', 'Kollam', 3, '07:25 AM', 70),
('B001', 'Chengannur', 4, '08:35 AM', 118),
('B001', 'Kottayam', 5, '09:20 AM', 148),
('B001', 'Alappuzha', 6, '10:00 AM', 185),
('B001', 'Ernakulam', 7, '11:00 AM', 228),
('B001', 'Chalakkudi', 8, '11:40 AM', 270),
('B001', 'Palakkad', 9, '01:40 PM', 328),
('B001', 'Malappuram', 10, '02:50 PM', 388),
('B001', 'Calicut', 11, '03:45 PM', 424),
('B001', 'Thalassery', 12, '04:45 PM', 471),
('B001', 'Kannur', 13, '05:15 PM', 495),
('B001', 'Payyannur', 14, '06:00 PM', 527),
('B001', 'Kasargod', 15, '07:00 PM', 585);

-- Routes for B002
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B002', 'Kollam', 1, '06:00 AM', 0),
('B002', 'Kottarakkara', 2, '06:35 AM', 22),
('B002', 'Pathanamthitta', 3, '07:25 AM', 53),
('B002', 'Changanassery', 4, '08:25 AM', 93),
('B002', 'Kayamkulam', 5, '09:10 AM', 125),
('B002', 'Alappuzha', 6, '09:50 AM', 155),
('B002', 'Kottayam', 7, '10:50 AM', 192),
('B002', 'Kattappana', 8, '12:30 PM', 265),
('B002', 'Muvattupuzha', 9, '01:50 PM', 335),
('B002', 'Kothamangalam', 10, '02:20 PM', 355),
('B002', 'Munnar', 11, '04:20 PM', 415);


--Routes for B003
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B003', 'Varkala', 1, '05:30 AM', 0),
('B003', 'Kollam', 2, '06:05 AM', 25),
('B003', 'Kayamkulam', 3, '06:50 AM', 65),
('B003', 'Alappuzha', 4, '07:25 AM', 95),
('B003', 'Ernakulam', 5, '08:25 AM', 150),
('B003', 'Guruvayoor', 6, '10:05 AM', 240),
('B003', 'Ponnani', 7, '10:55 AM', 285),
('B003', 'Calicut', 8, '12:00 PM', 360),
('B003', 'Kottakkal', 9, '12:35 PM', 395),
('B003', 'Kannur', 10, '02:00 PM', 465),
('B003', 'Bekal', 11, '03:15 PM', 540),
('B003', 'Kasargod', 12, '03:45 PM', 575);


--Routes for B004
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B004', 'Kottarakkara', 1, '09:00 PM', 0),
('B004', 'Sasthamkotta', 2, '09:35 PM', 20),
('B004', 'Karungappalli', 3, '10:05 PM', 38),
('B004', 'Kayamkulam', 4, '10:35 PM', 55),
('B004', 'Kochi', 5, '12:35 AM', 165),
('B004', 'Kodungalloor', 6, '01:25 AM', 205),
('B004', 'Kothamangalam', 7, '03:05 AM', 275),
('B004', 'Angamaly', 8, '03:35 AM', 295),
('B004', 'Mavelikkara', 9, '05:05 AM', 115),
('B004', 'Thodupuzha', 10, '06:05 AM', 230);



--Routes for B005
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B005', 'Thiruvananthapuram', 1, '07:00 AM', 0),
('B005', 'Kazhakkuttam', 2, '07:25 AM', 14),
('B005', 'Attingal', 3, '07:50 AM', 28),
('B005', 'Varkala', 4, '08:20 AM', 45),
('B005', 'Parippally', 5, '08:40 AM', 52),
('B005', 'Kollam', 6, '09:20 AM', 70),
('B005', 'Adoor', 7, '10:05 AM', 108),
('B005', 'Thiruvalla', 8, '10:50 AM', 148),
('B005', 'Ranni', 9, '11:35 AM', 178),
('B005', 'Changanassery', 10, '12:15 PM', 198),
('B005', 'Kottayam', 11, '12:45 PM', 220);


--Routes for B006
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B006', 'Varkala', 1, '08:00 AM', 0),
('B006', 'Attingal', 2, '08:25 AM', 20),
('B006', 'Kottiyam', 3, '08:55 AM', 50),
('B006', 'Kollam', 4, '09:10 AM', 60),
('B006', 'Adoor', 5, '09:55 AM', 100),
('B006', 'Thiruvalla', 6, '10:35 AM', 140),
('B006', 'Changanassery', 7, '10:55 AM', 160),
('B006', 'Kottayam', 8, '11:25 AM', 182),
('B006', 'Thodupuzha', 9, '12:05 PM', 230),
('B006', 'Thrissur', 10, '01:35 PM', 310),
('B006', 'Perinthalmanna', 11, '03:05 PM', 390),
('B006', 'Manjeri', 12, '03:25 PM', 410),
('B006', 'Malappuram', 13, '03:45 PM', 430),
('B006', 'Karippur', 14, '04:05 PM', 450),
('B006', 'Wayanad', 15, '05:35 PM', 520);


--Routes for B007
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B007', 'Pathanamthitta', 1, '07:30 AM', 0),
('B007', 'Changanassery', 2, '08:10 AM', 40),
('B007', 'Mavelikkara', 3, '08:40 AM', 65),
('B007', 'Alappuzha', 4, '09:10 AM', 95),
('B007', 'Kottayam', 5, '09:50 AM', 135),
('B007', 'Kochi', 6, '10:50 AM', 190),
('B007', 'Angamaly', 7, '11:25 AM', 225),
('B007', 'Chalakkudi', 8, '11:45 AM', 245),
('B007', 'Thrissur', 9, '12:15 PM', 270),
('B007', 'Palakkad', 10, '01:15 PM', 330),
('B007', 'Perinthalmanna', 11, '02:15 PM', 395),
('B007', 'Manjeri', 12, '02:40 PM', 415),
('B007', 'Nilambur', 13, '03:30 PM', 450),
('B007', 'Calicut', 14, '04:45 PM', 500);


--Routes for B008
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B008', 'Kottayam', 1, '08:00 AM', 0),
('B008', 'Kochi', 2, '08:55 AM', 65),
('B008', 'Kodungalloor', 3, '09:40 AM', 115),
('B008', 'Chalakkudi', 4, '10:00 AM', 135),
('B008', 'Thrissur', 5, '10:30 AM', 160),
('B008', 'Palakkad', 6, '11:30 AM', 220),
('B008', 'Perinthalmanna', 7, '12:15 PM', 285),
('B008', 'Manjeri', 8, '12:35 PM', 305),
('B008', 'Malappuram', 9, '12:55 PM', 325),
('B008', 'Wayanad', 10, '02:25 PM', 400);


--Routes for B009
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B009', 'Thrissur', 1, '10:00 PM', 0),
('B009', 'Palakkad', 2, '10:50 PM', 65),
('B009', 'Perinthalmanna', 3, '11:40 PM', 130),
('B009', 'Malappuram', 4, '12:00 AM', 150),
('B009', 'Manjeri', 5, '12:20 AM', 170),
('B009', 'Nilambur', 6, '01:00 AM', 205),
('B009', 'Calicut', 7, '02:15 AM', 275),
('B009', 'Wayanad', 8, '03:45 AM', 355),
('B009', 'Thalassery', 9, '05:15 AM', 425),
('B009', 'Kannur', 10, '05:50 AM', 455);


--Routes for B010
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B010', 'Kasargod', 1, '06:00 PM', 0),
('B010', 'Payyannur', 2, '06:40 PM', 30),
('B010', 'Kannur', 3, '07:15 PM', 55),
('B010', 'Thalassery', 4, '07:50 PM', 80),
('B010', 'Calicut', 5, '09:00 PM', 140),
('B010', 'Malappuram', 6, '09:50 PM', 185),
('B010', 'Palakkad Town', 7, '11:20 PM', 275),
('B010', 'Chalakkudi', 8, '12:20 AM', 335),
('B010', 'Ernakulam Town', 9, '01:00 AM', 375),
('B010', 'Alappuzha', 10, '02:00 AM', 435),
('B010', 'Kottayam', 11, '02:50 AM', 480),
('B010', 'Chengannur', 12, '03:20 AM', 505),
('B010', 'Kollam', 13, '04:00 AM', 555),
('B010', 'Varkala', 14, '04:30 AM', 580),
('B010', 'Thiruvananthapuram', 15, '05:15 AM', 625);



--Routes for B011
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B011', 'Munnar', 1, '12:00 PM', 0),
('B011', 'Kothamangalam', 2, '01:15 PM', 65),
('B011', 'Muvattupuzha', 3, '01:45 PM', 85),
('B011', 'Kattappana', 4, '02:45 PM', 145),
('B011', 'Kottayam', 5, '03:30 PM', 185),
('B011', 'Alappuzha', 6, '04:15 PM', 225),
('B011', 'Kayamkulam', 7, '04:50 PM', 255),
('B011', 'Changanassery', 8, '05:40 PM', 295),
('B011', 'Pathanamthitta', 9, '06:30 PM', 340),
('B011', 'Kottarakkara', 10, '07:15 PM', 380),
('B011', 'Kollam Junction', 11, '07:45 PM', 400);


--Routes for B012
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B012', 'Kasargod', 1, '06:00 PM', 0),
('B012', 'Bekal', 2, '06:25 PM', 15),
('B012', 'Kannur', 3, '07:15 PM', 65),
('B012', 'Kottakkal', 4, '08:30 PM', 130),
('B012', 'Calicut', 5, '09:00 PM', 155),
('B012', 'Ponnani', 6, '10:10 PM', 210),
('B012', 'Guruvayoor', 7, '10:50 PM', 240),
('B012', 'Ernakulam', 8, '12:30 AM', 320),
('B012', 'Alappuzha', 9, '01:30 AM', 370),
('B012', 'Kayamkulam', 10, '02:15 AM', 400),
('B012', 'Kollam', 11, '03:00 AM', 440),
('B012', 'Varkala', 12, '03:30 AM', 465);


--Routes for B013
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B013', 'Thodupuzha', 1, '12:00 PM', 0),
('B013', 'Mavelikkara', 2, '12:50 PM', 55),
('B013', 'Angamaly', 3, '01:40 PM', 105),
('B013', 'Kothamangalam', 4, '02:10 PM', 130),
('B013', 'Kodungalloor', 5, '03:00 PM', 180),
('B013', 'Kochi', 6, '03:45 PM', 215),
('B013', 'Kayamkulam', 7, '05:20 PM', 295),
('B013', 'Karungappalli', 8, '05:50 PM', 320),
('B013', 'Sasthamkotta', 9, '06:10 PM', 340),
('B013', 'Kottarakkara', 10, '06:40 PM', 365);


--Routes for B014
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B014', 'Kottayam', 1, '09:00 PM', 0),
('B014', 'Changanassery', 2, '09:25 PM', 20),
('B014', 'Ranni', 3, '10:05 PM', 60),
('B014', 'Thiruvalla', 4, '10:35 PM', 85),
('B014', 'Adoor', 5, '11:05 PM', 115),
('B014', 'Kollam', 6, '11:50 PM', 165),
('B014', 'Parippally', 7, '12:15 AM', 190),
('B014', 'Varkala', 8, '12:35 AM', 210),
('B014', 'Attingal', 9, '12:55 AM', 230),
('B014', 'Kazhakkuttam', 10, '01:10 AM', 245),
('B014', 'Thiruvananthapuram', 11, '01:30 AM', 265);


--Routes for B015
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B015', 'Wayanad', 1, '06:00 PM', 0),
('B015', 'Karippur', 2, '06:50 PM', 50),
('B015', 'Malappuram', 3, '07:15 PM', 75),
('B015', 'Manjeri', 4, '07:35 PM', 95),
('B015', 'Perinthalmanna', 5, '08:05 PM', 125),
('B015', 'Thrissur', 6, '09:00 PM', 190),
('B015', 'Thodupuzha', 7, '09:50 PM', 250),
('B015', 'Kottayam', 8, '10:30 PM', 290),
('B015', 'Changanassery', 9, '10:50 PM', 310),
('B015', 'Thiruvalla', 10, '11:10 PM', 330),
('B015', 'Adoor', 11, '11:40 PM', 360),
('B015', 'Kollam', 12, '12:20 AM', 410),
('B015', 'Kottiyam', 13, '12:40 AM', 430),
('B015', 'Attingal', 14, '01:05 AM', 455),
('B015', 'Varkala Outer', 15, '01:25 AM', 475);


--Routes for B016
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B016', 'Calicut', 1, '12:00 PM', 0),
('B016', 'Nilambur', 2, '12:45 PM', 50),
('B016', 'Mancheri', 3, '01:10 PM', 75),
('B016', 'Malappuram', 4, '01:30 PM', 95),
('B016', 'Perinthalmanna', 5, '01:55 PM', 120),
('B016', 'Palakkad', 6, '02:40 PM', 180),
('B016', 'Thrissur', 7, '03:20 PM', 240),
('B016', 'Chalakkudi', 8, '03:50 PM', 270),
('B016', 'Angamaly', 9, '04:10 PM', 290),
('B016', 'Kochi', 10, '04:50 PM', 340),
('B016', 'Kottayam', 11, '05:40 PM', 400),
('B016', 'Alappuzha', 12, '06:10 PM', 430),
('B016', 'Mavelikkara', 13, '06:40 PM', 460),
('B016', 'Changanassery', 14, '07:10 PM', 490),
('B016', 'Pathanamthitta', 15, '07:50 PM', 520);


--Routes for B017
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B017', 'Wayanad', 1, '05:00 PM', 0),
('B017', 'Malappuram', 2, '06:20 PM', 70),
('B017', 'Manjeri', 3, '06:45 PM', 90),
('B017', 'Perinthalmanna', 4, '07:15 PM', 120),
('B017', 'Palakkad', 5, '08:00 PM', 180),
('B017', 'Thrissur', 6, '08:40 PM', 240),
('B017', 'Chalakkudi', 7, '09:10 PM', 270),
('B017', 'Kodungalloor', 8, '09:40 PM', 300),
('B017', 'Kochi', 9, '10:20 PM', 340),
('B017', 'Kottayam', 10, '11:10 PM', 400);


--Routes for B018
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B018', 'Kannur', 1, '08:00 PM', 0),
('B018', 'Thalassery', 2, '08:30 PM', 20),
('B018', 'Calicut', 3, '09:40 PM', 90),
('B018', 'Nilambur', 4, '11:00 PM', 170),
('B018', 'Mancheri', 5, '11:25 PM', 190),
('B018', 'Malappuram', 6, '11:45 PM', 210),
('B018', 'Perinthalmanna', 7, '12:15 AM', 250),
('B018', 'Palakkad', 8, '01:00 AM', 310),
('B018', 'Thrissur', 9, '01:50 AM', 370);


--Routes for B019
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B019', 'Thodupuzha', 1, '05:00 PM', 0),
('B019', 'Aluva', 2, '06:45 PM', 85),
('B019', 'Ernakulam', 3, '07:15 PM', 105),
('B019', 'Kottayam', 4, '08:15 PM', 165),
('B019', 'Changanassery', 5, '08:45 PM', 185),
('B019', 'Pathanamthitta', 6, '09:30 PM', 225),
('B019', 'Kollam', 7, '10:30 PM', 280),
('B019', 'Attingal', 8, '11:15 PM', 315),
('B019', 'Varkala', 9, '11:35 PM', 330);



--Routes for B020
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME, DISTANCE) VALUES
('B020', 'Calicut', 1, '02:00 PM', 0),
('B020', 'Karipur', 2, '02:40 PM', 28),
('B020', 'Mancheri', 3, '03:10 PM', 45),
('B020', 'Malappuram', 4, '03:35 PM', 55),
('B020', 'Perinthalmanna', 5, '04:10 PM', 75),
('B020', 'Palakkad', 6, '05:10 PM', 125),
('B020', 'Thrissur', 7, '06:00 PM', 175),
('B020', 'Chalakkudi', 8, '06:30 PM', 195),
('B020', 'Angamaly', 9, '07:00 PM', 215),
('B020', 'Kochi', 10, '07:40 PM', 245),
('B020', 'Kottayam', 11, '09:00 PM', 295);




