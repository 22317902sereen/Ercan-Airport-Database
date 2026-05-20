INSERT INTO plane_models 
(model_name, manufacturer, capacity, weight_kg)
VALUES
('Boeing 737', 'Boeing', 189, 41413),

('Airbus A320', 'Airbus', 180, 42600),

('Embraer E190', 'Embraer', 114, 28000),

('Boeing 777', 'Boeing', 396, 134800),

('Airbus A330', 'Airbus', 300, 120000);



INSERT INTO airplanes
(plane_number, model_id, manufacture_year, status)
VALUES
('TC-101', 1, 2018, 'Active'),

('TC-202', 2, 2020, 'Maintenance'),

('TC-303', 3, 2017, 'Active'),

('TC-404', 4, 2015, 'Delayed'),

('TC-505', 5, 2021, 'Active');



INSERT INTO hangars
(hangar_name, location, capacity)
VALUES
('Hangar A', 'North Area', 5),

('Hangar B', 'East Area', 3),

('Hangar C', 'South Area', 4);



INSERT INTO employees
(ssn, full_name, phone, address, union_membership_no, employee_type)
VALUES
('100-11-1111', 'Ahmet Yilmaz', '0533-111-1111', 'Nicosia', 'U-1001', 'Technician'),

('100-22-2222', 'Merve Demir', '0533-222-2222', 'Kyrenia', 'U-1002', 'Technician'),

('100-33-3333', 'Omar Hassan', '0533-333-3333', 'Famagusta', 'U-1003', 'Technician'),

('100-44-4444', 'Sara Kaya', '0533-444-4444', 'Nicosia', 'U-1004', 'Traffic Controller'),

('100-55-5555', 'Ali Erkan', '0533-555-5555', 'Lefke', 'U-1005', 'Traffic Controller'),

('100-66-6666', 'Deniz Arslan', '0533-666-6666', 'Morphou', 'U-1006', 'Airport Employee');



INSERT INTO technicians
(technician_id, specialization)
VALUES
(1, 'Engine Systems'),

(2, 'Electrical Systems'),

(3, 'Safety Inspection');



INSERT INTO traffic_controllers
(controller_id, latest_medical_exam)
VALUES
(4, '2026-01-15'),

(5, '2025-12-10');



INSERT INTO tests
(test_name, description)
VALUES
('Engine Inspection', 'Checks engine performance and safety'),

('Electrical Test', 'Checks aircraft electrical systems'),

('Landing Gear Test', 'Checks landing gear condition'),

('Fuel System Test', 'Checks fuel pipes and tanks'),

('General Safety Check', 'Full aircraft safety inspection');



INSERT INTO technician_expertise
(technician_id, model_id)
VALUES
(1, 1),

(1, 4),

(2, 2),

(2, 5),

(3, 1),

(3, 3);



INSERT INTO airlines
(airline_name, country, contact_phone)
VALUES
('Cyprus Airways', 'Cyprus', '+357-22-100100'),

('Turkish Airlines', 'Turkey', '+90-212-100100'),

('Pegasus Airlines', 'Turkey', '+90-216-200200');



INSERT INTO hangar_stays
(plane_id, hangar_id, entry_date, exit_date)
VALUES
(1, 1, '2026-05-01 08:00', '2026-05-02 14:00'),

(2, 2, '2026-05-03 09:30', NULL),

(3, 1, '2026-05-04 11:00', '2026-05-04 18:00'),

(4, 3, '2026-05-05 07:45', '2026-05-06 10:15'),

(5, 2, '2026-05-06 13:00', NULL);



INSERT INTO maintenance_records
(plane_id, technician_id, test_id, test_date, hours_spent, result)
VALUES
(1, 1, 1, '2026-05-01', 4.5, 'Passed'),

(2, 2, 2, '2026-05-03', 3.0, 'Passed'),

(3, 3, 5, '2026-05-04', 2.5, 'Passed'),

(4, 1, 3, '2026-05-05', 5.0, 'Failed'),

(5, 2, 4, '2026-05-06', 4.0, 'Passed');



INSERT INTO flights
(flight_number, airline_id, plane_id,
departure_airport, arrival_airport,
departure_time, arrival_time, flight_status)
VALUES
('CY101', 1, 1,
'Ercan Airport', 'Istanbul Airport',
'2026-05-10 08:00', '2026-05-10 09:30', 'Scheduled'),

('TK202', 2, 2,
'Ercan Airport', 'Ankara Esenboga',
'2026-05-10 10:00', '2026-05-10 11:15', 'Delayed'),

('PG303', 3, 3,
'Ercan Airport', 'Izmir Adnan Menderes',
'2026-05-10 12:00', '2026-05-10 13:20', 'Scheduled'),

('CY404', 1, 4,
'Ercan Airport', 'Antalya Airport',
'2026-05-10 15:00', '2026-05-10 16:10', 'Cancelled'),

('TK505', 2, 5,
'Ercan Airport', 'Sabiha Gokcen',
'2026-05-10 18:00', '2026-05-10 19:30', 'Scheduled');