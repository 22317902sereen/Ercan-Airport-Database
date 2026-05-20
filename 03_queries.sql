SELECT 
    airplanes.plane_number,
    plane_models.model_name,
    plane_models.manufacturer,
    airplanes.manufacture_year,
    airplanes.status
FROM airplanes
JOIN plane_models
ON airplanes.model_id = plane_models.model_id;


SELECT 
    full_name,
    specialization
FROM technicians
JOIN employees
ON technicians.technician_id = employees.employee_id;


SELECT 
    flight_number,
    departure_airport,
    arrival_airport,
    flight_status
FROM flights
WHERE flight_status = 'Scheduled';


SELECT 
    airline_name,
    country
FROM airlines
ORDER BY airline_name ASC;


SELECT 
    manufacturer,
    COUNT(*) AS total_models
FROM plane_models
GROUP BY manufacturer;


SELECT 
    AVG(hours_spent) AS average_hours
FROM maintenance_records;


SELECT 
    full_name,
    employee_type
FROM employees
WHERE employee_type = 'Traffic Controller';


SELECT 
    flight_number,
    arrival_airport
FROM flights
WHERE arrival_airport LIKE '%Airport%';


SELECT 
    hangar_name,
    capacity
FROM hangars
WHERE capacity > 3;


SELECT 
    test_name,
    description
FROM tests;


SELECT 
    plane_number,
    status
FROM airplanes
WHERE status = 'Active';


SELECT 
    airline_name,
    COUNT(flight_id) AS total_flights
FROM flights
JOIN airlines
ON flights.airline_id = airlines.airline_id
GROUP BY airline_name;


SELECT 
    full_name,
    phone
FROM employees
ORDER BY full_name ASC;


SELECT 
    flight_number,
    departure_time,
    arrival_time
FROM flights
WHERE flight_status = 'Delayed';


SELECT 
    technicians.specialization,
    COUNT(maintenance_records.record_id) AS total_records
FROM maintenance_records
JOIN technicians
ON maintenance_records.technician_id = technicians.technician_id
GROUP BY technicians.specialization;