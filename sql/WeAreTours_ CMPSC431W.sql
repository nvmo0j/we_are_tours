CREATE TABLE EMPLOYEE
(
    EMPLOYEE_ID CHAR(5) NOT NULL,
    ENAME VARCHAR(25) NOT NULL,
    ADDRESS VARCHAR(50),
    EBIRTH_DATE DATE,
    HIRE_DATE DATE,
    SALARY DECIMAL(10,2),
    BUSINESS_PHONE VARCHAR(15),
    HOME_PHONE  VARCHAR(15),
    JOB_CATEGORY VARCHAR(25),
    OT_APPROVED BOOLEAN,
    OT_APPROVAL_DATE DATE,
    OT_NOTES VARCHAR(100),
    TOUR_HOURS INT,
    SUPERVISOR_ID CHAR(5),
    PRIMARY KEY(EMPLOYEE_ID),
    FOREIGN KEY(SUPERVISOR_ID) REFERENCES EMPLOYEE(EMPLOYEE_ID)
);

-- drivers reports to monroe hayes, tour guides report to kaiser craig
-- available for overtime: gabrielle valentine, akari pacheco, reid ho
-- not available for overtime: luisa randall, maryam acosta, angela steele
INSERT INTO EMPLOYEE VALUES ('38763', 'Kaiser Craig', '65 Main St, State College, PA', '1980-05-12', '2010-06-01', 145000.00, '814-555-1234', '814-555-5678', 'Administration', FALSE, NULL, NULL, 0, NULL); -- top of the company
INSERT INTO EMPLOYEE VALUES ('47368', 'Monroe Hayes', '015 Oak St, Miami, FL', '1987-12-05', '2014-08-18', 120000.00, '305-555-9876', '305-555-4321', 'Administration', FALSE, NULL, NULL, 0, '38763'); -- reports to kaiser craig
INSERT INTO EMPLOYEE VALUES ('02872', 'Luisa Randall', '1226 Oak Ave, Los Angeles, CA', '1985-11-23', '2012-09-15', 65000.00, '213-555-9876', '213-555-4321', 'Tour Guide', FALSE, NULL, NULL, 1850, '38763');
INSERT INTO EMPLOYEE VALUES ('62832', 'Gabrielle Valentine', '76 Pine St, New York, NY', '1990-02-14', '2015-04-20', 60000.00, '212-555-2468', '212-555-1357', 'Tour Guide', TRUE, '2023-05-10', 'Approved for overtime during holiday season.', 2150, '38763');
INSERT INTO EMPLOYEE VALUES ('92297', 'Akari Pacheco', '89 Birch St, Denver, CO', '1991-03-22', '2017-06-30', 61500.00, '303-555-2468', '303-555-1357', 'Tour Guide', TRUE, '2023-06-05', 'Approved for overtime during spring break.', 2050, '38763');
INSERT INTO EMPLOYEE VALUES ('19312', 'Maryam Acosta', '77 Cedar St, Chicago, IL', '1988-07-30', '2013-11-05', 74000.00, '312-555-7890', '312-555-6789', 'Driver', FALSE, NULL, NULL, 1600, '47368');
INSERT INTO EMPLOYEE VALUES ('83654', 'Reid Ho', '542 Maple St, Seattle, WA', '1992-09-18', '2016-02-12', 68500.00, '206-555-2468', '206-555-1357', 'Driver', TRUE, '2023-04-20', 'Approved for overtime during summer season.', 2300, '47368');
INSERT INTO EMPLOYEE VALUES ('01826', 'Angela Steele', '787 Willow St, Austin, TX', '1989-10-10', '2018-01-15', 77000.00, '512-555-7890', '512-555-6789', 'Driver', FALSE, NULL, NULL, 1200, '47368');

CREATE TABLE CERTIFICATION
(
    CERT_NUMBER CHAR(5) NOT NULL,
    CERT_TYPE VARCHAR(25) NOT NULL,
    CDL_CLASS CHAR(2),
    ISSUE_DATE DATE,
    EXPIRATION_DATE DATE,
    EMPLOYEE_ID CHAR(5) NOT NULL,
    FOREIGN KEY(EMPLOYEE_ID) REFERENCES EMPLOYEE(EMPLOYEE_ID),
    PRIMARY KEY(CERT_NUMBER)
);
-- every driver must have a commercial driver license (CDL) certification, and every tour guide must have first aid and CPR certifications.
-- drivers must specifically have a CDL class (B or C) certification, while tour guides do not require a CDL class.
-- drivers can also have first aid and CPR certifications, but it is not required.
-- class B license also covers class C vehicles, but not vice versa.
INSERT INTO CERTIFICATION VALUES ('C001', 'First Aid', NULL, '2024-01-15', '2027-01-15', '02872');
INSERT INTO CERTIFICATION VALUES ('C002', 'CPR', NULL, '2025-06-10', '2028-06-10', '02872');
INSERT INTO CERTIFICATION VALUES ('C003', 'Commercial Driver License', 'B', '2023-03-20', '2027-03-20', '19312');
INSERT INTO CERTIFICATION VALUES ('C004', 'Commercial Driver License', 'C', '2022-11-05', '2028-11-05', '83654');
INSERT INTO CERTIFICATION VALUES ('C005', 'Commercial Driver License', 'B', '2023-02-15', '2029-02-15', '01826');
INSERT INTO CERTIFICATION VALUES ('C006', 'First Aid', NULL, '2026-05-10', '2030-05-10', '62832');
INSERT INTO CERTIFICATION VALUES ('C007', 'CPR', NULL, '2026-09-12', '2029-09-12', '62832');
INSERT INTO CERTIFICATION VALUES ('C008', 'First Aid', NULL, '2025-07-18', '2028-07-18', '92297');
INSERT INTO CERTIFICATION VALUES ('C009', 'CPR', NULL, '2024-11-22', '2027-11-22', '92297');
INSERT INTO CERTIFICATION VALUES ('C010', 'First Aid', NULL, '2026-03-05', '2029-03-05', '83654');
INSERT INTO CERTIFICATION VALUES ('C011', 'CPR', NULL, '2025-08-30', '2028-08-30', '83654');
INSERT INTO CERTIFICATION VALUES ('C012', 'First Aid', NULL, '2024-04-12', '2027-04-12', '01826');
INSERT INTO CERTIFICATION VALUES ('C013', 'CPR', NULL, '2025-10-18', '2027-10-18', '01826');
INSERT INTO CERTIFICATION VALUES ('C014', 'First Aid', NULL, '2025-02-20', '2028-02-20', '19312');
INSERT INTO CERTIFICATION VALUES ('C015', 'CPR', NULL, '2025-02-20', '2027-02-20', '19312');

CREATE TABLE CUSTOMER
(
    CUSTOMER_ID CHAR(7) NOT NULL,
    CNAME VARCHAR(50) NOT NULL,
    ADDRESS VARCHAR(50),
    BIRTH_DATE DATE,
    PHONE VARCHAR(15),
    ACCESSIBILITY_NEEDS VARCHAR(100),
    PRIMARY KEY(CUSTOMER_ID)
);

INSERT INTO CUSTOMER VALUES ('7268298', 'Stephanie Johnson', '286 Pine St, San Francisco, CA', '1985-03-15', '415-555-1234', 'Wheelchair Accessible');
INSERT INTO CUSTOMER VALUES ('2623782', 'Michael Thompson', '45 Oak St, New York, NY', '1999-07-22', '212-555-5678', NULL);
INSERT INTO CUSTOMER VALUES ('3287230', 'Emily Davis', '12 Maple St, Chicago, IL', '1988-11-05', '312-555-9876', 'Extra Legroom');
INSERT INTO CUSTOMER VALUES ('9827364', 'David Martinez', '758 Cider St, Miami, FL', '1992-02-10', '305-555-4321', NULL);
INSERT INTO CUSTOMER VALUES ('7263847', 'Olivia Wilson', '56 Birch St, Seattle, WA', '2000-09-18', '206-555-2468', NULL);
INSERT INTO CUSTOMER VALUES ('8273645', 'James Anderson', '34 Cedar St, Denver, CO', '1991-12-30', '303-555-1357', NULL);
INSERT INTO CUSTOMER VALUES ('9283746', 'Sophia Lee', '89 Willow St, Austin, TX', '1989-05-25', '512-555-7890', NULL);
INSERT INTO CUSTOMER VALUES ('7263849', 'William Brown', '123 Elm St, Los Angeles, CA', '1986-08-12', '213-555-6789', NULL);
INSERT INTO CUSTOMER VALUES ('8273648', 'Ava Taylor', '456 Spruce St, Boston, MA', '1993-03-05', '617-555-2468', NULL);
INSERT INTO CUSTOMER VALUES ('9283749', 'Benjamin Harris', '789 Pine St, Philadelphia, PA', '1984-11-20', '215-555-1357', 'Extra Legroom');


CREATE TABLE CITY
(
    CITY_NAME VARCHAR(50) NOT NULL,
    STATE VARCHAR(25) NOT NULL,
    PRIMARY KEY(CITY_NAME, STATE)
);

-- incorporated main cities as well as smaller cities including state college, allentown, and orlando
-- also included cities from different regions of the country to provide a diverse range of tour destinations
INSERT INTO CITY VALUES ('State College', 'PA');
INSERT INTO CITY VALUES ('Miami', 'FL');
INSERT INTO CITY VALUES ('Allentown', 'PA');
INSERT INTO CITY VALUES ('Pittsburgh', 'PA');
INSERT INTO CITY VALUES ('Los Angeles', 'CA');
INSERT INTO CITY VALUES ('New York', 'NY');
INSERT INTO CITY VALUES ('Chicago', 'IL');
INSERT INTO CITY VALUES ('Seattle', 'WA');
INSERT INTO CITY VALUES ('Denver', 'CO');
INSERT INTO CITY VALUES ('Austin', 'TX');
INSERT INTO CITY VALUES ('San Francisco', 'CA');
INSERT INTO CITY VALUES ('Orlando', 'FL');
INSERT INTO CITY VALUES ('Las Vegas', 'NV');
INSERT INTO CITY VALUES ('Boston', 'MA');
INSERT INTO CITY VALUES ('Washington', 'DC');
INSERT INTO CITY VALUES ('Philadelphia', 'PA');
INSERT INTO CITY VALUES ('Houston', 'TX');
INSERT INTO CITY VALUES ('Phoenix', 'AZ');
INSERT INTO CITY VALUES ('San Diego', 'CA');
INSERT INTO CITY VALUES ('Dallas', 'TX');
INSERT INTO CITY VALUES ('Atlanta', 'GA');

CREATE TABLE VEHICLE_TYPE 
(
    VEHICLE_TYPE VARCHAR(25) NOT NULL,
    REQUIRED_CDL_CLASS CHAR(2) NOT NULL,
    PRIMARY KEY(VEHICLE_TYPE)
);


-- required cdl class is B for buses and C for all other vehicles
-- buses can carry more passengers than vans, mini buses, SUVs, conversion vans, and off-road vehicles
INSERT INTO VEHICLE_TYPE VALUES ('Bus', 'B');
INSERT INTO VEHICLE_TYPE VALUES ('Van', 'C');
INSERT INTO VEHICLE_TYPE VALUES ('Mini Bus', 'C');
INSERT INTO VEHICLE_TYPE VALUES ('Mini Van', 'C');
INSERT INTO VEHICLE_TYPE VALUES ('SUV', 'C');
INSERT INTO VEHICLE_TYPE VALUES ('Conversion Van', 'C');
INSERT INTO VEHICLE_TYPE VALUES ('Off-Road Vehicle', 'C');

CREATE TABLE VEHICLE
(
    VEHICLE_ID CHAR(5) NOT NULL,
    VIN CHAR(17) NOT NULL,
    VEHICLE_TYPE VARCHAR(25) NOT NULL,
    CAPACITY INT NOT NULL,
    YEAR_BUILT INT NOT NULL,
    MILEAGE INT NOT NULL,
    SERVICE_MILEAGE INT NOT NULL,
    SERVICE_DATE DATE NOT NULL,
    MANUFACTURER VARCHAR(25) NOT NULL,
    STATUS VARCHAR(25) NOT NULL,
    PRIMARY KEY(VEHICLE_ID),
    FOREIGN KEY(VEHICLE_TYPE) REFERENCES VEHICLE_TYPE(VEHICLE_TYPE)
);

-- added a variety of vehicles anticipating different tour sizes and needs!
-- from smaller to larger tour groups, and including different types of vehicles for different terrains and purposes
-- service mileage is the mileage at which the vehicle was last serviced, and service date gives the date of the last service.
-- mileage - service mileage gives the miles driven since the last service. 
INSERT INTO VEHICLE VALUES ('V001', '1HGCM82633A123456', 'Bus', 55, 2018, 120000, 112000, '2025-01-15', 'Motor Coach Industries', 'Active');
INSERT INTO VEHICLE VALUES ('V002', '1FTFW1EF1EKE12345', 'Van', 15, 2020, 80000, 76000, '2026-09-10', 'Ford', 'Active');
INSERT INTO VEHICLE VALUES ('V003', '1GNSKCKC0FR123456', 'Mini Bus', 22, 2019, 100000, 94000, '2026-03-05', 'Mercedes-Benz', 'Active');
INSERT INTO VEHICLE VALUES ('V004', '1C4RJFBG0FC123456', 'Mini Van', 14, 2021, 90000, 86000, '2025-04-20', 'Mercedes-Benz', 'Active');
INSERT INTO VEHICLE VALUES ('V005', '1AYGAIDIA7D2J8982', 'SUV', 7, 2021, 60000, 57000, '2026-04-20', 'Jeep', 'Active');
INSERT INTO VEHICLE VALUES ('V006', '1FTSW21R08E123456', 'Conversion Van', 9, 2017, 110000, 103000, '2025-05-15', 'Ford', 'Active');
INSERT INTO VEHICLE VALUES ('V007', '1N6AD0ER3FN123456', 'Off-Road Vehicle', 5, 2022, 40000, 38000, '2024-06-10', 'Toyota', 'Active');

CREATE TABLE ACCOMMODATION
(
    ACCOMMODATION_NAME VARCHAR(50) NOT NULL,
    PRIMARY KEY(ACCOMMODATION_NAME)
);  

-- considering most vehicles are equipped with basic amenities, but also including some additional accommodations for passenger comfort and convenience
-- purposely made vehicles more up to date with modern amenities, such as USB charging ports and climate control, to enhance the overall tour experience
INSERT INTO ACCOMMODATION VALUES ('Wi-Fi');
INSERT INTO ACCOMMODATION VALUES ('Air Conditioning');
INSERT INTO ACCOMMODATION VALUES ('Reclining Seats');
INSERT INTO ACCOMMODATION VALUES ('Restroom');
INSERT INTO ACCOMMODATION VALUES ('TV/Entertainment System');
INSERT INTO ACCOMMODATION VALUES ('Wheelchair Accessible');
INSERT INTO ACCOMMODATION VALUES ('Extra Legroom');
INSERT INTO ACCOMMODATION VALUES ('Power Outlets');
INSERT INTO ACCOMMODATION VALUES ('Overhead Storage');
INSERT INTO ACCOMMODATION VALUES ('Climate Control');
INSERT INTO ACCOMMODATION VALUES ('USB Charging Ports');


CREATE TABLE MEDICAL_FACILITY
(
    FACILITY_ID CHAR(5) NOT NULL,
    FACILITY_NAME VARCHAR(50) NOT NULL,
    FACILITY_TYPE VARCHAR(25) NOT NULL,
    ADDRESS VARCHAR(50) NOT NULL,
    PHONE VARCHAR(15) NOT NULL,
    OPEN_24_HOURS BOOLEAN NOT NULL,
    CITY_NAME VARCHAR(50) NOT NULL,
    STATE VARCHAR(25) NOT NULL,
    PRIMARY KEY(FACILITY_ID),
    FOREIGN KEY(CITY_NAME, STATE) REFERENCES CITY(CITY_NAME, STATE)
);

-- included a variety of medical facilities across different states and cities, one hospital in each tour city
-- also included some well-known medical centers to ensure that customers have access to high-quality healthcare services, considering customers different health needs and preferences
-- included medical facilities that are open 24 hours to ensure that customers have access to medical care at any time, especially during emergencies
-- these medical facilities are located in major cities and tourist destinations to ensure that customers have access to medical care while traveling
-- researched actual medical facilities: names and addresses are real, phone numbers are placeholders
INSERT INTO MEDICAL_FACILITY VALUES ('MF001', 'Mount Nittany Medical Center', 'Hospital', '1800 E Park Ave, State College, PA 16803', '814-555-1234', TRUE, 'State College', 'PA');
INSERT INTO MEDICAL_FACILITY VALUES ('MF002', 'HCA Florida Mercy Hospital', 'Hospital', '3663 S Miami Ave, Miami, FL 33133', '305-555-5678', TRUE, 'Miami', 'FL');
INSERT INTO MEDICAL_FACILITY VALUES ('MF003', 'Lehigh Valley Hospital', 'Hospital', '1200 S Cedar Crest Blvd, Allentown, PA 18103', '610-555-9876', TRUE, 'Allentown', 'PA');
INSERT INTO MEDICAL_FACILITY VALUES ('MF004', 'UPMC Presbyterian', 'Hospital', '200 Lothrop St, Pittsburgh, PA 15213', '412-555-4321', TRUE, 'Pittsburgh', 'PA');
INSERT INTO MEDICAL_FACILITY VALUES ('MF005', 'Cedars-Sinai Medical Center', 'Hospital', '8700 Beverly Blvd, Los Angeles, CA 90048', '213-555-2468', TRUE, 'Los Angeles', 'CA');
INSERT INTO MEDICAL_FACILITY VALUES ('MF006', 'Mount Sinai Hospital', 'Hospital', '1468 Madison Ave, New York, NY 10029', '212-555-1357', TRUE, 'New York', 'NY');
INSERT INTO MEDICAL_FACILITY VALUES ('MF007', 'Northwestern Memorial Hospital', 'Hospital', '251 E Huron St, Chicago, IL 60611', '312-555-7890', TRUE, 'Chicago', 'IL');
INSERT INTO MEDICAL_FACILITY VALUES ('MF008', 'Swedish Medical Center', 'Hospital', '747 Broadway, Seattle, WA 98122', '206-555-6789', TRUE, 'Seattle', 'WA');
INSERT INTO MEDICAL_FACILITY VALUES ('MF009', 'Denver Health Medical Center', 'Hospital', '777 Bannock St, Denver, CO 80204', '303-555-2468', TRUE, 'Denver', 'CO');
INSERT INTO MEDICAL_FACILITY VALUES ('MF010', 'St. David''s Medical Center', 'Hospital', '919 E 32nd St, Austin, TX 78705', '512-555-1357', TRUE, 'Austin', 'TX');
INSERT INTO MEDICAL_FACILITY VALUES ('MF011', 'UCSF Medical Center', 'Hospital', '505 Parnassus Ave, San Francisco, CA 94143', '415-555-7890', TRUE, 'San Francisco', 'CA');
INSERT INTO MEDICAL_FACILITY VALUES ('MF012', 'Orlando Health', 'Hospital', '601 E Rollins St, Orlando, FL 32803', '407-555-2468', TRUE, 'Orlando', 'FL');
INSERT INTO MEDICAL_FACILITY VALUES ('MF013', 'Houston Methodist Hospital', 'Hospital', '6565 Fannin St, Houston, TX 77030', '713-555-2468', TRUE, 'Houston', 'TX');
INSERT INTO MEDICAL_FACILITY VALUES ('MF014', 'Banner University Medical Center', 'Hospital', '1111 E McDowell Rd, Phoenix, AZ 85006', '602-555-1357', TRUE, 'Phoenix', 'AZ');
INSERT INTO MEDICAL_FACILITY VALUES ('MF015', 'UC San Diego Health', 'Hospital', '200 W Arbor Dr, San Diego, CA 92103', '858-555-7890', TRUE, 'San Diego', 'CA');
INSERT INTO MEDICAL_FACILITY VALUES ('MF016', 'Parkland Health & Hospital System', 'Hospital', '5201 Harry Hines Blvd, Dallas, TX 75235', '214-555-2468', TRUE, 'Dallas', 'TX');
INSERT INTO MEDICAL_FACILITY VALUES ('MF017', 'Emory University Hospital', 'Hospital', '1364 Clifton Rd NE, Atlanta, GA 30322', '404-555-1357', TRUE, 'Atlanta', 'GA');
CREATE TABLE TOUR
(
    TOUR_ID CHAR(5) NOT NULL,
    TOUR_NAME VARCHAR(50) NOT NULL,
    BASE_PRICE DECIMAL(10,2),
    DEPARTURE_DATE DATE,
    RETURN_DATE DATE,
    VEHICLE_ID CHAR(5),
    START_CITY VARCHAR(50) NOT NULL,
    START_STATE VARCHAR(25) NOT NULL,
    PRIMARY KEY(TOUR_ID),
    FOREIGN KEY(VEHICLE_ID) REFERENCES VEHICLE(VEHICLE_ID),
    FOREIGN KEY(START_CITY, START_STATE) REFERENCES CITY(CITY_NAME, STATE)
);

-- tours T001-T008 have already taken place (before December 2026), so they  receive customer ratings
-- tours T009-T018 are upcoming in 2027, so their ratings stay empty until each tour ends
-- no vehicle is assigned to two tours at the same time
INSERT INTO TOUR VALUES ('T001', 'Pennsylvania Prospective Athletes Tour', 1500.00, '2026-09-15', '2026-09-20', 'V001', 'State College', 'PA');
INSERT INTO TOUR VALUES ('T002', 'Disney World Adventure', 2500.00, '2026-09-22', '2026-09-28', 'V002', 'Orlando', 'FL');
INSERT INTO TOUR VALUES ('T003', 'California Coast Road Trip', 3000.00, '2026-10-01', '2026-10-11', 'V003', 'Los Angeles', 'CA');
INSERT INTO TOUR VALUES ('T004', 'New York City Botanical Gardens Tour', 2000.00, '2026-10-05', '2026-10-10', 'V004', 'New York', 'NY');
INSERT INTO TOUR VALUES ('T005', 'Chicago Architecture River Cruise', 1800.00, '2026-10-15', '2026-10-20', 'V005', 'Chicago', 'IL');
INSERT INTO TOUR VALUES ('T006', 'Seattle Hiking and Nature Tour', 2200.00, '2026-10-22', '2026-10-28', 'V006', 'Seattle', 'WA');
INSERT INTO TOUR VALUES ('T007', 'Denver Ski and Snowboarding Cabin Adventure', 2800.00, '2026-11-25', '2026-12-05', 'V007', 'Denver', 'CO');
INSERT INTO TOUR VALUES ('T008', 'Austin Music and Food Festival Tour', 2400.00, '2026-11-10', '2026-11-15', 'V001', 'Austin', 'TX');
INSERT INTO TOUR VALUES ('T009', 'San Francisco Tech and Innovation Tour', 3200.00, '2027-01-08', '2027-01-13', 'V002', 'San Francisco', 'CA');
INSERT INTO TOUR VALUES ('T010', 'Las Vegas Entertainment and Nightlife Tour', 2600.00, '2027-01-20', '2027-01-25', 'V003', 'Las Vegas', 'NV');
INSERT INTO TOUR VALUES ('T011', 'Boston University Orientation and Campus Tour', 2100.00, '2027-02-01', '2027-02-05', 'V004', 'Boston', 'MA');
INSERT INTO TOUR VALUES ('T012', 'Washington D.C. Historical Landmarks Tour', 2300.00, '2027-02-10', '2027-02-15', 'V005', 'Washington', 'DC');
INSERT INTO TOUR VALUES ('T013', 'Philadelphia Lil Uzi Vert Concert and City Tour', 1900.00, '2027-03-01', '2027-03-06', 'V006', 'Philadelphia', 'PA');
INSERT INTO TOUR VALUES ('T014', 'Houston Space Center and NASA Tour', 2700.00, '2027-03-10', '2027-03-15', 'V007', 'Houston', 'TX');
INSERT INTO TOUR VALUES ('T015', 'Phoenix Desert Adventure and Hiking Tour', 2500.00, '2027-03-20', '2027-03-25', 'V001', 'Phoenix', 'AZ');
INSERT INTO TOUR VALUES ('T016', 'San Diego Beach and Surfing Tour', 2800.00, '2027-05-01', '2027-05-06', 'V002', 'San Diego', 'CA');
INSERT INTO TOUR VALUES ('T017', 'Dallas Cowboys Stadium Tour and Game Experience', 3000.00, '2027-01-05', '2027-01-09', 'V003', 'Dallas', 'TX');
INSERT INTO TOUR VALUES ('T018', 'Atlanta Oil Painting and Art Exhibition Tour', 2200.00, '2027-04-10', '2027-04-15', 'V004', 'Atlanta', 'GA');

CREATE TABLE SUBSTITUTION 
(
    SUB_ID CHAR(5) NOT NULL,
    SUB_DATE DATE NOT NULL,
    ROLE_COVERED VARCHAR(25) NOT NULL,
    REASON VARCHAR(100),
    TOUR_ID CHAR(5) NOT NULL,
    REPLACED_EMPLOYEE_ID CHAR(5) NOT NULL,
    REPLACEMENT_EMPLOYEE_ID CHAR(5) NOT NULL,
    PRIMARY KEY(SUB_ID),
    FOREIGN KEY(TOUR_ID) REFERENCES TOUR(TOUR_ID),
    FOREIGN KEY(REPLACED_EMPLOYEE_ID) REFERENCES EMPLOYEE(EMPLOYEE_ID),
    FOREIGN KEY(REPLACEMENT_EMPLOYEE_ID) REFERENCES EMPLOYEE(EMPLOYEE_ID)
);

-- substitutions only happen on tours that already took place (T001-T008)
-- the replacement employee is always someone already working on that tour (cross-trained crew)
-- tour guides hold no CDL, so only another driver can cover a driving role
INSERT INTO SUBSTITUTION VALUES ('S001', '2026-10-08', 'Tour Guide', 'Lead guide came down with the flu and could not finish the tour.', 'T003', '02872', '92297'); -- akari pacheco covers for luisa randall
INSERT INTO SUBSTITUTION VALUES ('S002', '2026-10-25', 'Tour Guide', 'Guide sprained an ankle on a hiking trail.', 'T006', '62832', '83654'); -- reid ho (driver with first aid/cpr) covers guiding
INSERT INTO SUBSTITUTION VALUES ('S003', '2026-11-12', 'Driver', 'Driver had a leg cramp at a stop and could not keep driving for the rest of the day.', 'T008', '01826', '19312'); -- relief driver maryam acosta (cdl b) takes over the bus

CREATE TABLE TOUR_EXTENSION
(
    EXTENSION_ID CHAR(5) NOT NULL,
    REQUEST_DATE DATE NOT NULL,
    DAYS_ADDED INT NOT NULL,
    EXTENSION_STATUS VARCHAR(25) NOT NULL,
    TOUR_ID CHAR(5) NOT NULL,
    PRIMARY KEY(EXTENSION_ID),
    FOREIGN KEY(TOUR_ID) REFERENCES TOUR(TOUR_ID)
);

-- an extension adds 1-7 days and can only be approved if every driver on the tour is approved for overtime with at least 2,000 tour hours
-- reid ho is the only driver who qualifies (approved, 2300 hours), maryam acosta and angela steele are not approved for overtime
-- approved extensions are already reflected in the tour's return date (T002 was 9/22-9/26, T007 was 11/25-12/02)
-- customers can also request an extension in advance for an upcoming tour (E005-E007), which is reviewed before the tour departs
INSERT INTO TOUR_EXTENSION VALUES ('E001', '2026-09-24', 2, 'Approved', 'T002'); -- driver reid ho eligible, van V002 free
INSERT INTO TOUR_EXTENSION VALUES ('E002', '2026-10-17', 2, 'Denied', 'T005');   -- driver maryam acosta not approved for overtime
INSERT INTO TOUR_EXTENSION VALUES ('E003', '2026-11-13', 1, 'Denied', 'T008');   -- drivers angela steele and maryam acosta not approved for overtime
INSERT INTO TOUR_EXTENSION VALUES ('E004', '2026-11-28', 3, 'Approved', 'T007'); -- driver reid ho eligible, off-road vehicle V007 free
INSERT INTO TOUR_EXTENSION VALUES ('E005', '2026-12-01', 2, 'Pending', 'T014');  -- driver reid ho eligible, waiting on crew/vehicle check
INSERT INTO TOUR_EXTENSION VALUES ('E006', '2026-12-08', 3, 'Pending', 'T016');  -- driver reid ho eligible, waiting on crew/vehicle check
INSERT INTO TOUR_EXTENSION VALUES ('E007', '2026-11-30', 1, 'Denied', 'T013');   -- driver maryam acosta not approved for overtime


CREATE TABLE WORKS_ON
(
    EMPLOYEE_ID CHAR(5) NOT NULL,
    TOUR_ID CHAR(5) NOT NULL,
    TOUR_ROLE VARCHAR(25) NOT NULL,
    START_DATE DATE NOT NULL,
    END_DATE DATE,
    WORKED_OVERTIME BOOLEAN,
    PRIMARY KEY(EMPLOYEE_ID, TOUR_ID),
    FOREIGN KEY(EMPLOYEE_ID) REFERENCES EMPLOYEE(EMPLOYEE_ID),
    FOREIGN KEY(TOUR_ID) REFERENCES TOUR(TOUR_ID)
);

-- drivers: maryam acosta (cdl b), angela steele (cdl b) and reid ho (cdl c)
-- the bus (V001) needs a class b cdl, so only maryam acosta or angela steele can drive it, reid ho drives the class c vehicles
-- no employee works two tours at the same time (T003/T004 and T009/T017 overlap, so they have different crews)
-- every driver's cdl is valid for the whole tour (maryam acosta's cdl expires 2027-03-20, so she isn't scheduled after T013)
-- luisa randall's first aid expires 2027-01-15, so she isn't scheduled on 2027 tours until she renews it
-- T005 is a small suv tour run by one employee who is both driver and tour guide (maryam acosta holds a cdl + first aid and cpr)
-- T003 (11 days) adds a second guide for part of the tour, and T008 (bus) carries a relief driver
-- worked_overtime is TRUE only on the approved extensions (T002, T007), and NULL for upcoming tours that haven't happened yet
INSERT INTO WORKS_ON VALUES ('19312', 'T001', 'Driver', '2026-09-15', '2026-09-20', FALSE);
INSERT INTO WORKS_ON VALUES ('02872', 'T001', 'Tour Guide', '2026-09-15', '2026-09-20', FALSE);
INSERT INTO WORKS_ON VALUES ('83654', 'T002', 'Driver', '2026-09-22', '2026-09-28', TRUE);
INSERT INTO WORKS_ON VALUES ('62832', 'T002', 'Tour Guide', '2026-09-22', '2026-09-28', TRUE);
INSERT INTO WORKS_ON VALUES ('01826', 'T003', 'Driver', '2026-10-01', '2026-10-11', FALSE);
INSERT INTO WORKS_ON VALUES ('02872', 'T003', 'Tour Guide', '2026-10-01', '2026-10-08', FALSE); -- left the tour sick, see substitution S001
INSERT INTO WORKS_ON VALUES ('92297', 'T003', 'Assistant Tour Guide', '2026-10-06', '2026-10-11', FALSE);
INSERT INTO WORKS_ON VALUES ('83654', 'T004', 'Driver', '2026-10-05', '2026-10-10', FALSE);
INSERT INTO WORKS_ON VALUES ('62832', 'T004', 'Tour Guide', '2026-10-05', '2026-10-10', FALSE);
INSERT INTO WORKS_ON VALUES ('19312', 'T005', 'Driver and Tour Guide', '2026-10-15', '2026-10-20', FALSE);
INSERT INTO WORKS_ON VALUES ('83654', 'T006', 'Driver', '2026-10-22', '2026-10-28', FALSE);
INSERT INTO WORKS_ON VALUES ('62832', 'T006', 'Tour Guide', '2026-10-22', '2026-10-25', FALSE); -- sprained ankle, see substitution S002
INSERT INTO WORKS_ON VALUES ('83654', 'T007', 'Driver', '2026-11-25', '2026-12-05', TRUE);
INSERT INTO WORKS_ON VALUES ('92297', 'T007', 'Tour Guide', '2026-11-25', '2026-12-05', TRUE);
INSERT INTO WORKS_ON VALUES ('01826', 'T008', 'Driver', '2026-11-10', '2026-11-15', FALSE);
INSERT INTO WORKS_ON VALUES ('19312', 'T008', 'Relief Driver', '2026-11-10', '2026-11-15', FALSE);
INSERT INTO WORKS_ON VALUES ('02872', 'T008', 'Tour Guide', '2026-11-10', '2026-11-15', FALSE);
INSERT INTO WORKS_ON VALUES ('83654', 'T009', 'Driver', '2027-01-08', '2027-01-13', NULL);
INSERT INTO WORKS_ON VALUES ('62832', 'T009', 'Tour Guide', '2027-01-08', '2027-01-13', NULL);
INSERT INTO WORKS_ON VALUES ('19312', 'T010', 'Driver', '2027-01-20', '2027-01-25', NULL);
INSERT INTO WORKS_ON VALUES ('62832', 'T010', 'Tour Guide', '2027-01-20', '2027-01-25', NULL);
INSERT INTO WORKS_ON VALUES ('83654', 'T011', 'Driver', '2027-02-01', '2027-02-05', NULL);
INSERT INTO WORKS_ON VALUES ('92297', 'T011', 'Tour Guide', '2027-02-01', '2027-02-05', NULL);
INSERT INTO WORKS_ON VALUES ('01826', 'T012', 'Driver', '2027-02-10', '2027-02-15', NULL);
INSERT INTO WORKS_ON VALUES ('62832', 'T012', 'Tour Guide', '2027-02-10', '2027-02-15', NULL);
INSERT INTO WORKS_ON VALUES ('19312', 'T013', 'Driver', '2027-03-01', '2027-03-06', NULL);
INSERT INTO WORKS_ON VALUES ('92297', 'T013', 'Tour Guide', '2027-03-01', '2027-03-06', NULL);
INSERT INTO WORKS_ON VALUES ('83654', 'T014', 'Driver', '2027-03-10', '2027-03-15', NULL);
INSERT INTO WORKS_ON VALUES ('92297', 'T014', 'Tour Guide', '2027-03-10', '2027-03-15', NULL);
INSERT INTO WORKS_ON VALUES ('01826', 'T015', 'Driver', '2027-03-20', '2027-03-25', NULL);
INSERT INTO WORKS_ON VALUES ('62832', 'T015', 'Tour Guide', '2027-03-20', '2027-03-25', NULL);
INSERT INTO WORKS_ON VALUES ('83654', 'T016', 'Driver', '2027-05-01', '2027-05-06', NULL);
INSERT INTO WORKS_ON VALUES ('92297', 'T016', 'Tour Guide', '2027-05-01', '2027-05-06', NULL);
INSERT INTO WORKS_ON VALUES ('01826', 'T017', 'Driver', '2027-01-05', '2027-01-09', NULL);
INSERT INTO WORKS_ON VALUES ('92297', 'T017', 'Tour Guide', '2027-01-05', '2027-01-09', NULL);
INSERT INTO WORKS_ON VALUES ('01826', 'T018', 'Driver', '2027-04-10', '2027-04-15', NULL);
INSERT INTO WORKS_ON VALUES ('62832', 'T018', 'Tour Guide', '2027-04-10', '2027-04-15', NULL);

CREATE TABLE BOOKS
(
    CUSTOMER_ID CHAR(7) NOT NULL,
    TOUR_ID CHAR(5) NOT NULL,
    BOOKING_DATE DATE NOT NULL,
    ROOM_TYPE VARCHAR(25) NOT NULL,
    AMOUNT_PAID DECIMAL(10,2) NOT NULL,
    RATING INT CHECK (RATING BETWEEN 1 AND 5),
    PRIMARY KEY(CUSTOMER_ID, TOUR_ID),
    FOREIGN KEY(CUSTOMER_ID) REFERENCES CUSTOMER(CUSTOMER_ID),
    FOREIGN KEY(TOUR_ID) REFERENCES TOUR(TOUR_ID)
);

-- amount paid depends on room type: double = base price, single = base + $300, triple = base - $150, suite = base + $750
-- ratings are only given for tours that are over (T001-T008), upcoming tours (T009-T018) have NULL ratings
-- every booking date is before the tour departs, and no customer is booked on two tours at the same time
-- stephanie johnson (wheelchair) is only booked on vehicles with a wheelchair lift (V001,V002, V003)
-- emily davis and benjamin harris (extra legroom) are only booked on vehicles with extra legroom (V001, V003, V006)
-- no tour has more bookings than its vehicle's capacity
INSERT INTO BOOKS VALUES ('3287230', 'T001', '2026-07-02', 'Single', 1800.00, 5);
INSERT INTO BOOKS VALUES ('2623782', 'T001', '2026-07-20', 'Double', 1500.00, 4);
INSERT INTO BOOKS VALUES ('9827364', 'T002', '2026-06-14', 'Suite', 3250.00, 5);
INSERT INTO BOOKS VALUES ('8273648', 'T002', '2026-08-01', 'Double', 2500.00, 4);
INSERT INTO BOOKS VALUES ('7268298', 'T003', '2026-07-10', 'Double', 3000.00, 5);
INSERT INTO BOOKS VALUES ('7263847', 'T003', '2026-08-05', 'Triple', 2850.00, 4);
INSERT INTO BOOKS VALUES ('7263849', 'T003', '2026-08-22', 'Single', 3300.00, 3);
INSERT INTO BOOKS VALUES ('2623782', 'T004', '2026-08-15', 'Double', 2000.00, 5);
INSERT INTO BOOKS VALUES ('8273648', 'T005', '2026-09-01', 'Single', 2100.00, 3);
INSERT INTO BOOKS VALUES ('9283746', 'T005', '2026-09-10', 'Double', 1800.00, 2);
INSERT INTO BOOKS VALUES ('3287230', 'T006', '2026-08-28', 'Double', 2200.00, 4);
INSERT INTO BOOKS VALUES ('7263847', 'T006', '2026-09-03', 'Single', 2500.00, 3);
INSERT INTO BOOKS VALUES ('8273645', 'T007', '2026-09-15', 'Suite', 3550.00, 5);
INSERT INTO BOOKS VALUES ('9283746', 'T007', '2026-10-01', 'Double', 2800.00, 5);
INSERT INTO BOOKS VALUES ('9283749', 'T008', '2026-09-20', 'Single', 2700.00, 4);
INSERT INTO BOOKS VALUES ('9283746', 'T008', '2026-08-30', 'Triple', 2250.00, 4);
INSERT INTO BOOKS VALUES ('9827364', 'T008', '2026-10-05', 'Double', 2400.00, 5);
INSERT INTO BOOKS VALUES ('7268298', 'T009', '2026-10-12', 'Single', 3500.00, NULL);
INSERT INTO BOOKS VALUES ('7263849', 'T009', '2026-10-30', 'Double', 3200.00, NULL);
INSERT INTO BOOKS VALUES ('9283749', 'T010', '2026-11-02', 'Double', 2600.00, NULL);
INSERT INTO BOOKS VALUES ('7263849', 'T010', '2026-11-05', 'Suite', 3350.00, NULL);
INSERT INTO BOOKS VALUES ('2623782', 'T011', '2026-11-10', 'Single', 2400.00, NULL);
INSERT INTO BOOKS VALUES ('8273648', 'T011', '2026-11-18', 'Double', 2100.00, NULL);
INSERT INTO BOOKS VALUES ('8273645', 'T012', '2026-11-20', 'Double', 2300.00, NULL);
INSERT INTO BOOKS VALUES ('7263847', 'T012', '2026-12-01', 'Single', 2600.00, NULL);
INSERT INTO BOOKS VALUES ('3287230', 'T013', '2026-11-25', 'Double', 1900.00, NULL);
INSERT INTO BOOKS VALUES ('9283749', 'T013', '2026-12-02', 'Triple', 1750.00, NULL);
INSERT INTO BOOKS VALUES ('9827364', 'T014', '2026-11-15', 'Suite', 3450.00, NULL);
INSERT INTO BOOKS VALUES ('8273645', 'T015', '2026-12-03', 'Triple', 2350.00, NULL);
INSERT INTO BOOKS VALUES ('7263847', 'T016', '2026-12-05', 'Double', 2800.00, NULL);
INSERT INTO BOOKS VALUES ('7263849', 'T016', '2026-12-09', 'Single', 3100.00, NULL);
INSERT INTO BOOKS VALUES ('2623782', 'T017', '2026-10-20', 'Double', 3000.00, NULL);
INSERT INTO BOOKS VALUES ('9283746', 'T018', '2026-12-10', 'Suite', 2950.00, NULL);


CREATE TABLE EQUIPPED_WITH
(
    VEHICLE_ID CHAR(5) NOT NULL,
    ACCOMMODATION_NAME VARCHAR(50) NOT NULL,
    PRIMARY KEY(VEHICLE_ID, ACCOMMODATION_NAME),
    FOREIGN KEY(VEHICLE_ID) REFERENCES VEHICLE(VEHICLE_ID),
    FOREIGN KEY(ACCOMMODATION_NAME) REFERENCES ACCOMMODATION(ACCOMMODATION_NAME)
);

-- larger vehicles carry more amenities, the bus (V001) has every accommodation
-- only V001, V002 and V003 have a wheelchair lift, and only V001, V003 and V006 have extra legroom
-- the off-road vehicle (V007) is built for rough terrain, so it only has the basics
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'Wi-Fi');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'Air Conditioning');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'Reclining Seats');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'Restroom');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'TV/Entertainment System');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'Wheelchair Accessible');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'Extra Legroom');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'Power Outlets');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'Overhead Storage');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'Climate Control');
INSERT INTO EQUIPPED_WITH VALUES ('V001', 'USB Charging Ports');
INSERT INTO EQUIPPED_WITH VALUES ('V002', 'Wi-Fi');
INSERT INTO EQUIPPED_WITH VALUES ('V002', 'Air Conditioning');
INSERT INTO EQUIPPED_WITH VALUES ('V002', 'Wheelchair Accessible');
INSERT INTO EQUIPPED_WITH VALUES ('V002', 'Climate Control');
INSERT INTO EQUIPPED_WITH VALUES ('V002', 'USB Charging Ports');
INSERT INTO EQUIPPED_WITH VALUES ('V003', 'Wi-Fi');
INSERT INTO EQUIPPED_WITH VALUES ('V003', 'Air Conditioning');
INSERT INTO EQUIPPED_WITH VALUES ('V003', 'Reclining Seats');
INSERT INTO EQUIPPED_WITH VALUES ('V003', 'Wheelchair Accessible');
INSERT INTO EQUIPPED_WITH VALUES ('V003', 'Extra Legroom');
INSERT INTO EQUIPPED_WITH VALUES ('V003', 'Overhead Storage');
INSERT INTO EQUIPPED_WITH VALUES ('V003', 'Climate Control');
INSERT INTO EQUIPPED_WITH VALUES ('V003', 'USB Charging Ports');
INSERT INTO EQUIPPED_WITH VALUES ('V004', 'Air Conditioning');
INSERT INTO EQUIPPED_WITH VALUES ('V004', 'Power Outlets');
INSERT INTO EQUIPPED_WITH VALUES ('V004', 'USB Charging Ports');
INSERT INTO EQUIPPED_WITH VALUES ('V005', 'Air Conditioning');
INSERT INTO EQUIPPED_WITH VALUES ('V005', 'Climate Control');
INSERT INTO EQUIPPED_WITH VALUES ('V005', 'USB Charging Ports');
INSERT INTO EQUIPPED_WITH VALUES ('V006', 'Wi-Fi');
INSERT INTO EQUIPPED_WITH VALUES ('V006', 'Air Conditioning');
INSERT INTO EQUIPPED_WITH VALUES ('V006', 'Reclining Seats');
INSERT INTO EQUIPPED_WITH VALUES ('V006', 'TV/Entertainment System');
INSERT INTO EQUIPPED_WITH VALUES ('V006', 'Extra Legroom');
INSERT INTO EQUIPPED_WITH VALUES ('V006', 'Power Outlets');
INSERT INTO EQUIPPED_WITH VALUES ('V007', 'Air Conditioning');
INSERT INTO EQUIPPED_WITH VALUES ('V007', 'USB Charging Ports');


CREATE TABLE STOPS_AT
(
    TOUR_ID CHAR(5) NOT NULL,
    CITY_NAME VARCHAR(50) NOT NULL,
    STATE VARCHAR(25) NOT NULL,
    STOP_ORDER INT NOT NULL,
    ARRIVAL_DATE DATE NOT NULL,
    OVERNIGHT BOOLEAN NOT NULL,
    PRIMARY KEY(TOUR_ID, CITY_NAME, STATE),
    FOREIGN KEY(TOUR_ID) REFERENCES TOUR(TOUR_ID),
    FOREIGN KEY(CITY_NAME, STATE) REFERENCES CITY(CITY_NAME, STATE)
);

-- stop 1 is always the tour's start city on its departure date, every tour returns there at the end
-- every arrival date falls between the tour's departure and return dates
-- some cities (philadelphia, allentown, houston, austin, etc.) appear on several tours, which is useful for medical facility lookups by stop
INSERT INTO STOPS_AT VALUES ('T001', 'State College', 'PA', 1, '2026-09-15', TRUE);
INSERT INTO STOPS_AT VALUES ('T001', 'Pittsburgh', 'PA', 2, '2026-09-17', TRUE);
INSERT INTO STOPS_AT VALUES ('T001', 'Philadelphia', 'PA', 3, '2026-09-18', TRUE);
INSERT INTO STOPS_AT VALUES ('T001', 'Allentown', 'PA', 4, '2026-09-19', FALSE);
INSERT INTO STOPS_AT VALUES ('T002', 'Orlando', 'FL', 1, '2026-09-22', TRUE);
INSERT INTO STOPS_AT VALUES ('T002', 'Miami', 'FL', 2, '2026-09-26', TRUE);
INSERT INTO STOPS_AT VALUES ('T003', 'Los Angeles', 'CA', 1, '2026-10-01', TRUE);
INSERT INTO STOPS_AT VALUES ('T003', 'San Diego', 'CA', 2, '2026-10-03', TRUE);
INSERT INTO STOPS_AT VALUES ('T003', 'San Francisco', 'CA', 3, '2026-10-07', TRUE);
INSERT INTO STOPS_AT VALUES ('T004', 'New York', 'NY', 1, '2026-10-05', TRUE);
INSERT INTO STOPS_AT VALUES ('T004', 'Philadelphia', 'PA', 2, '2026-10-08', FALSE);
INSERT INTO STOPS_AT VALUES ('T005', 'Chicago', 'IL', 1, '2026-10-15', TRUE);
INSERT INTO STOPS_AT VALUES ('T006', 'Seattle', 'WA', 1, '2026-10-22', TRUE);
INSERT INTO STOPS_AT VALUES ('T007', 'Denver', 'CO', 1, '2026-11-25', TRUE);
INSERT INTO STOPS_AT VALUES ('T008', 'Austin', 'TX', 1, '2026-11-10', TRUE);
INSERT INTO STOPS_AT VALUES ('T008', 'Houston', 'TX', 2, '2026-11-12', TRUE);
INSERT INTO STOPS_AT VALUES ('T008', 'Dallas', 'TX', 3, '2026-11-13', TRUE);
INSERT INTO STOPS_AT VALUES ('T009', 'San Francisco', 'CA', 1, '2027-01-08', TRUE);
INSERT INTO STOPS_AT VALUES ('T010', 'Las Vegas', 'NV', 1, '2027-01-20', TRUE);
INSERT INTO STOPS_AT VALUES ('T010', 'Phoenix', 'AZ', 2, '2027-01-23', TRUE);
INSERT INTO STOPS_AT VALUES ('T011', 'Boston', 'MA', 1, '2027-02-01', TRUE);
INSERT INTO STOPS_AT VALUES ('T011', 'New York', 'NY', 2, '2027-02-03', TRUE);
INSERT INTO STOPS_AT VALUES ('T012', 'Washington', 'DC', 1, '2027-02-10', TRUE);
INSERT INTO STOPS_AT VALUES ('T012', 'Philadelphia', 'PA', 2, '2027-02-13', TRUE);
INSERT INTO STOPS_AT VALUES ('T013', 'Philadelphia', 'PA', 1, '2027-03-01', TRUE);
INSERT INTO STOPS_AT VALUES ('T013', 'Allentown', 'PA', 2, '2027-03-04', FALSE);
INSERT INTO STOPS_AT VALUES ('T014', 'Houston', 'TX', 1, '2027-03-10', TRUE);
INSERT INTO STOPS_AT VALUES ('T014', 'Austin', 'TX', 2, '2027-03-13', TRUE);
INSERT INTO STOPS_AT VALUES ('T015', 'Phoenix', 'AZ', 1, '2027-03-20', TRUE);
INSERT INTO STOPS_AT VALUES ('T015', 'Las Vegas', 'NV', 2, '2027-03-23', TRUE);
INSERT INTO STOPS_AT VALUES ('T016', 'San Diego', 'CA', 1, '2027-05-01', TRUE);
INSERT INTO STOPS_AT VALUES ('T016', 'Los Angeles', 'CA', 2, '2027-05-04', TRUE);
INSERT INTO STOPS_AT VALUES ('T017', 'Dallas', 'TX', 1, '2027-01-05', TRUE);
INSERT INTO STOPS_AT VALUES ('T017', 'Austin', 'TX', 2, '2027-01-07', FALSE);
INSERT INTO STOPS_AT VALUES ('T018', 'Atlanta', 'GA', 1, '2027-04-10', TRUE);

