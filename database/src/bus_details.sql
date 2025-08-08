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
    PRIMARY KEY (BUS_ID, STATION),
    FOREIGN KEY (BUS_ID) REFERENCES bus(BUS_ID)
);

CREATE TABLE seat_booking (
    ID INTEGER PRIMARY KEY AUTOINCREMENT, 
    BUS_ID TEXT NOT NULL,
    SEAT_NUMBER TEXT NOT NULL,
    JOURNEY_DATE TEXT NOT NULL,
    SOURCE_STATION TEXT NOT NULL,
    DESTINATION_STATION TEXT NOT NULL,
    IS_OCCUPIED BOOLEAN NOT NULL DEFAULT 1,
    USER_ID TEXT,
    BOOKED_TIME TEXT DEFAULT CURRENT_TIMESTAMP,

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
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B001', 'Thiruvananthapuram Central', 1, '08:00 AM'),
('B001', 'Varkala Outer', 2, '08:30 AM'),
('B001', 'Kollam', 3, '09:00 AM'),
('B001', 'Chengannur ', 4, '09:30 AM'),
('B001', 'Kottayam', 5, '10:00 AM'),
('B001', 'Alappuzha', 6, '10:30 AM'),
('B001', 'Ernakulam Town', 7, '11:00 AM'),
('B001', 'Chalakkudi', 8, '11:30 AM'),
('B001', 'Palakkad Town', 9, '12:00 PM'),
('B001', 'Malappuram', 10, '12:30 PM'),
('B001', 'Calicut', 11, '01:00 PM'),
('B001', 'Thalassery', 12, '01:30 PM'),
('B001', 'Kannur', 13, '02:00 PM'),
('B001', 'Payyannur', 14, '02:30 PM'),
('B001', 'Kasargod', 15, '03:00 PM');
-- Routes for B002
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B002', 'Kollam Junction', 1, '08:00 AM'),
('B002', 'Kottarakkara', 2, '08:30 AM'),
('B002', 'Pathanamthitta', 3, '09:00 AM'),
('B002', 'Changanassery', 4, '09:30 AM'),
('B002', 'Kayamkulam', 5, '10:00 AM'),
('B002', 'Alappuzha', 6, '10:30 AM'),
('B002', 'Kottayam', 7, '11:00 AM'),
('B002', 'Kattappana', 8, '11:30 AM'),
('B002', 'Muvattupuzha', 9, '12:00 PM'),
('B002', 'Kothamangalam', 10, '12:30 PM'),
('B002', 'Munnar', 11, '01:00 PM');

--Routes for B003
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B003', 'Varkala Outer ', 1, '08:00 AM'),
('B003', 'Kollam', 2, '08:30 AM'),
('B003', 'Kayamkulam', 3, '09:00 AM'),
('B003', 'Alappuzha', 4, '09:30 AM'),
('B003', 'Ernakulam', 5, '10:00 AM'),
('B003', 'Guruvayoor', 6, '10:30 AM'),
('B003', 'Ponnani', 7, '11:00 AM'),
('B003', 'Calicut', 8, '11:30 AM'),
('B003', 'Kottakkal', 9, '12:00 PM'),
('B003', 'Kannur', 10, '12:30 PM'),
('B003', 'Bekal', 11, '01:00 PM'),
('B003', 'Kasargod', 12, '01:30 PM');

--Routes for B004
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B004', 'Kottarakkara', 1, '08:00 AM'),
('B004', 'Sasthamkotta', 2, '08:30 AM'),
('B004', 'Karungappalli', 3, '09:00 AM'),
('B004', 'Kayamkulam', 4, '09:30 AM'),
('B004', 'Kochi', 5, '10:00 AM'),
('B004', 'Kodungalloor', 6, '10:30 AM'),
('B004', 'Kothamangalam', 7, '11:00 AM'),
('B004', 'Angamaly', 8, '11:30 AM'),
('B004', 'Mavelikkara', 9, '12:00 PM'),
('B004', 'Thodupuzha', 10, '12:30 PM');


--Routes for B005
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B005', 'Thiruvananthapuram Central', 1, '08:00 AM'),
('B005', 'Kazhakkuttam', 2, '08:30 AM'),
('B005', 'Attingal', 3, '09:00 AM'),
('B005', 'Varkala Outer', 4, '09:30 AM'),
('B005', 'Parippally', 5, '10:00 AM'),
('B005', 'Kollam', 6, '10:30 AM'),
('B005', 'Adoor', 7, '11:00 AM'),
('B005', 'Thiruvalla', 8, '11:30 AM'),
('B005', 'Ranni', 9, '12:00 PM'),
('B005', 'Changanassery', 10, '12:30 PM'),
('B005', 'Kottayam', 11, '01:00 PM');

--Routes for B006
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B006', 'Varkala Outer', 1, '08:00 AM'),
('B006', 'Attingal', 2, '08:30 AM'),
('B006', 'Kottiyam', 3, '09:00 AM'),
('B006', 'Kollam', 4, '09:30 AM'),
('B006', 'Adoor', 5, '10:00 AM'),
('B006', 'Thiruvalla', 6, '10:30 AM'),
('B006', 'Changanassery', 7, '11:00 AM'),
('B006', 'Kottayam', 8, '11:30 AM'),
('B006', 'Thodupuzha', 9, '12:00 PM'),
('B006', 'Thrissur', 10, '12:30 PM'),
('B006', 'Perninthalmanna', 11, '01:00 PM'),
('B006', 'Mancheri', 12, '01:30 PM'),
('B006', 'Malappuram', 13, '02:00 PM'),
('B006', 'Karippur', 14, '02:30 PM'),
('B006', 'Wayanad', 15, '03:00 PM');


--Routes for B007
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B007', 'Pathanamthitta', 1, '08:00 AM'),
('B007', 'Changanassery', 2, '08:30 AM'),
('B007', 'Mavelikkara', 3, '09:00 AM'),
('B007', 'Alappuzha', 4, '09:30 AM'),
('B007', 'Kottayam', 5, '10:00 AM'),
('B007', 'Kochi', 6, '10:30 AM'),
('B007', 'Angamaly', 7, '11:00 AM'),
('B007', 'Chalakkudi', 8, '11:30 AM'),
('B007', 'Thrissur', 9, '12:00 PM'),
('B007', 'Palakkad', 10, '12:30 PM'),
('B007', 'Perinthalmanna', 11, '01:00 PM'),
('B007', 'Mancheri', 12, '01:30 PM'),
('B007', 'Nilambur', 13, '02:00 PM'),
('B007', 'Calicut', 14, '02:30 PM');

--Routes for B008
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B008', 'Kottayam', 1, '08:00 AM'),
('B008', 'Kochi', 2, '08:30 AM'),
('B008', 'Kodungalloor', 3, '09:00 AM'),
('B008', 'Chalakkudi', 4, '09:30 AM'),
('B008', 'Thrissur', 5, '10:00 AM'),
('B008', 'Palakkad', 6, '10:30 AM'),
('B008', 'Perinthalmanna', 7, '11:00 AM'),
('B008', 'Manjeri', 8, '11:30 AM'),
('B008', 'Malappuram', 9, '12:00 PM'),
('B008', 'Wayanad', 10, '12:30 PM');

--Routes for B009
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B009', 'Thrissur', 1, '08:00 AM'),
('B009', 'Palakkad', 2, '08:30 AM'),
('B009', 'Perinthalmanna', 3, '09:00 AM'),
('B009', 'Malappuram', 4, '09:30 AM'),
('B009', 'Manjeri', 5, '10:00 AM'),
('B009', 'Nilambur', 6, '10:30 AM'),
('B009', 'Calicut', 7, '11:00 AM'),
('B009', 'Wayanad', 8, '11:30 AM'),
('B009', 'Thalassery', 9, '12:00 PM'),
('B009', 'Kannur', 10, '12:30 PM');

--Routes for B010
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B010', 'Kasargod', 1, '08:00 AM'),
('B010', 'Payyannur', 2, '08:30 AM'),
('B010', 'Kannur', 3, '09:00 AM'),
('B010', 'Thalassery', 4, '09:30 AM'),
('B010', 'Calicut', 5, '10:00 AM'),
('B010', 'Malappuram', 6, '10:30 AM'),
('B010', 'Palakkad Town', 7, '11:00 AM'),
('B010', 'Chalakkudi', 8, '11:30 AM'),
('B010', 'Ernakulam Town', 9, '12:00 PM'),
('B010', 'Alappuzha', 10, '12:30 PM'),
('B010', 'Kottayam', 11, '01:00 PM'),
('B010', 'Chengannur', 12, '01:30 PM'),
('B010', 'Kollam Junction', 13, '02:00 PM'),
('B010', 'Varkala Outer', 14, '02:30 PM'),
('B010', 'Thiruvananthapuram Central', 15, '03:00 PM');



--Routes for B011
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B011', 'Munnar', 1, '08:00 AM'),
('B011', 'Kothamangalam', 2, '08:30 AM'),
('B011', 'Muvattupuzha', 3, '09:00 AM'),
('B011', 'Kattappana', 4, '09:30 AM'),
('B011', 'Kottayam', 5, '10:00 AM'),
('B011', 'Alappuzha', 6, '10:30 AM'),
('B011', 'Kayamkulam', 7, '11:00 AM'),
('B011', 'Changanassery', 8, '11:30 AM'),
('B011', 'Pathanamthitta', 9, '12:00 PM'),
('B011', 'Kottarakkara', 10, '12:30 PM'),
('B011', 'Kollam Junction', 11, '01:00 PM');

--Routes for B012
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B012', 'Kasargod', 1, '08:00 AM'),
('B012', 'Bekal', 2, '08:30 AM'),
('B012', 'Kannur', 3, '09:00 AM'),
('B012', 'Kottakkal', 4, '09:30 AM'),
('B012', 'Calicut', 5, '10:00 AM'),
('B012', 'Ponnani', 6, '10:30 AM'),
('B012', 'Guruvayoor', 7, '11:00 AM'),
('B012', 'Ernakulam', 8, '11:30 AM'),
('B012', 'Alappuzha', 9, '12:00 PM'),
('B012', 'Kayamkulam', 10, '12:30 PM'),
('B012', 'Kollam', 11, '01:00 PM'),
('B012', 'Varkala Outer', 12, '01:30 PM');

--Routes for B013
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B013', 'Thodupuzha', 1, '08:00 AM'),
('B013', 'Mavelikkara', 2, '08:30 AM'),
('B013', 'Angamaly', 3, '09:00 AM'),
('B013', 'Kothamangalam', 4, '09:30 AM'),
('B013', 'Kodungalloor', 5, '10:00 AM'),
('B013', 'Kochi', 6, '10:30 AM'),
('B013', 'Kayamkulam', 7, '11:00 AM'),
('B013', 'Karungappalli', 8, '11:30 AM'),
('B013', 'Sasthamkotta', 9, '12:00 PM'),
('B013', 'Kottarakkara', 10, '12:30 PM');

--Routes for B014
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B014', 'Kottayam', 1, '08:00 AM'),
('B014', 'Changanassery', 2, '08:30 AM'),
('B014', 'Ranni', 3, '09:00 AM'),
('B014', 'Thiruvalla', 4, '09:30 AM'),
('B014', 'Adoor', 5, '10:00 AM'),
('B014', 'Kollam', 6, '10:30 AM'),
('B014', 'Parippally', 7, '11:00 AM'),
('B014', 'Varkala Outer', 8, '11:30 AM'),
('B014', 'Attingal', 9, '12:00 PM'),
('B014', 'Kazhakkuttam', 10, '12:30 PM'),
('B014', 'Thiruvananthapuram Central', 11, '01:00 PM');

--Routes for B015
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B015', 'Wayanad', 1, '08:00 AM'),
('B015', 'Karippur', 2, '08:30 AM'),
('B015', 'Malappuram', 3, '09:00 AM'),
('B015', 'Manjeri', 4, '09:30 AM'),
('B015', 'Perninthalmanna', 5, '10:00 AM'),
('B015', 'Thrissur', 6, '10:30 AM'),
('B015', 'Thodupuzha', 7, '11:00 AM'),
('B015', 'Kottayam', 8, '11:30 AM'),
('B015', 'Changanassery', 9, '12:00 PM'),
('B015', 'Thiruvalla', 10, '12:30 PM'),
('B015', 'Adoor', 11, '01:00 PM'),
('B015', 'Kollam', 12, '01:30 PM'),
('B015', 'Kottiyam', 13, '02:00 PM'),
('B015', 'Attingal', 14, '02:30 PM'),
('B015', 'Varkala Outer', 15, '03:00 PM');

--Routes for B016
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B016', 'Calicut', 1, '08:00 AM'),
('B016', 'Nilambur', 2, '08:30 AM'),
('B016', 'Mancheri', 3, '09:00 AM'),
('B016', 'Malappuram', 4, '09:30 AM'),
('B016', 'Perinthalmanna', 5, '10:00 AM'),
('B016', 'Palakkad', 6, '10:30 AM'),
('B016', 'Thrissur', 7, '11:00 AM'),
('B016', 'Chalakkudi', 8, '11:30 AM'),
('B016', 'Angamaly', 9, '12:00 PM'),
('B016', 'Kochi', 10, '12:30 PM'),
('B016', 'Kottayam', 11, '01:00 PM'),
('B016', 'Alappuzha', 12, '01:30 PM'),
('B016', 'Mavelikkara', 13, '02:00 PM'),
('B016', 'Changanassery', 14, '02:30 PM'),
('B016', 'Pathanamthitta', 15, '03:00 PM');

--Routes for B017
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B017', 'Wayanad', 1, '08:00 AM'),
('B017', 'Malappuram', 2, '08:30 AM'),
('B017', 'Manjeri', 3, '09:00 AM'),
('B017', 'Perinthalmanna', 4, '09:30 AM'),
('B017', 'Palakkad', 5, '10:00 AM'),
('B017', 'Thrissur', 6, '10:30 AM'),
('B017', 'Chalakkudi', 7, '11:00 AM'),
('B017', 'Kodungalloor', 8, '11:30 AM'),
('B017', 'Kochi', 9, '12:00 PM'),
('B017', 'Kottayam', 10, '12:30 PM');

--Routes for B018
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B018', 'Kannur', 1, '08:00 AM'),
('B018', 'Thalassery', 2, '08:30 AM'),
('B018', 'Calicut', 3, '09:00 AM'),
('B018', 'Nilambur', 4, '09:30 AM'),
('B018', 'Mancheri', 5, '10:00 AM'),
('B018', 'Malappuram', 6, '10:30 AM'),
('B018', 'Perinthalmanna', 7, '11:00 AM'),
('B018', 'Palakkad', 8, '11:30 AM'),
('B018', 'Thrissur', 9, '12:00 PM');

--Routes for B019
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES
('B019', 'Idukki', 1, '08:00 AM'),
('B019', 'Aluva', 2, '08:30 AM'),
('B019', 'Ernakulam', 3, '09:00 AM'),
('B019', 'Kottayam', 4, '09:30 AM'),
('B019', 'Changanassery', 5, '10:00 AM'),
('B019', 'Pathanamthitta', 6, '10:30 AM'),
('B019', 'Kollam', 7, '11:00 AM'),
('B019', 'Attingal', 8, '11:30 AM');

--Routes for B020
INSERT INTO route (BUS_ID, STATION, STOP_ORDER, ARRIVAL_TIME) VALUES

('B020', 'Calicut', 1, '08:00 AM'),
('B020', 'Karipur', 2, '08:30 AM'),
('B020', 'Mancheri', 3, '09:00 AM'),
('B020', 'Malappuram', 4, '09:30 AM'),
('B020', 'Perinthalmanna', 5, '10:00 AM'),
('B020', 'Palakkad', 6, '10:30 AM'),
('B020', 'Thrissur', 7, '11:00 AM'),
('B020', 'Chalakkudi', 8, '11:30 AM'),
('B020', 'Angamaly', 9, '12:00 PM'),
('B020', 'Kochi', 10, '12:30 PM'),
('B020', 'Kottayam', 11, '01:00 PM');



