CREATE TABLE plane_models (
    model_id INTEGER PRIMARY KEY AUTOINCREMENT,
    model_name TEXT NOT NULL,
    manufacturer TEXT NOT NULL,
    capacity INTEGER NOT NULL,
    weight_kg REAL NOT NULL
);

CREATE TABLE airplanes (
    plane_id INTEGER PRIMARY KEY AUTOINCREMENT,
    plane_number TEXT UNIQUE NOT NULL,
    model_id INTEGER NOT NULL,
    manufacture_year INTEGER,
    status TEXT NOT NULL,

    FOREIGN KEY (model_id)
        REFERENCES plane_models(model_id)
);

CREATE TABLE hangars (
    hangar_id INTEGER PRIMARY KEY AUTOINCREMENT,
    hangar_name TEXT NOT NULL,
    location TEXT NOT NULL,
    capacity INTEGER NOT NULL
);

CREATE TABLE hangar_stays (
    stay_id INTEGER PRIMARY KEY AUTOINCREMENT,
    plane_id INTEGER NOT NULL,
    hangar_id INTEGER NOT NULL,
    entry_date TEXT NOT NULL,
    exit_date TEXT,

    FOREIGN KEY (plane_id)
        REFERENCES airplanes(plane_id),

    FOREIGN KEY (hangar_id)
        REFERENCES hangars(hangar_id)
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ssn TEXT UNIQUE NOT NULL,
    full_name TEXT NOT NULL,
    phone TEXT,
    address TEXT,
    union_membership_no TEXT UNIQUE NOT NULL,
    employee_type TEXT NOT NULL
);

CREATE TABLE technicians (
    technician_id INTEGER PRIMARY KEY,
    specialization TEXT NOT NULL,

    FOREIGN KEY (technician_id)
        REFERENCES employees(employee_id)
);

CREATE TABLE traffic_controllers (
    controller_id INTEGER PRIMARY KEY,
    latest_medical_exam TEXT NOT NULL,

    FOREIGN KEY (controller_id)
        REFERENCES employees(employee_id)
);

CREATE TABLE tests (
    test_id INTEGER PRIMARY KEY AUTOINCREMENT,
    test_name TEXT NOT NULL,
    description TEXT
);

CREATE TABLE maintenance_records (
    record_id INTEGER PRIMARY KEY AUTOINCREMENT,
    plane_id INTEGER NOT NULL,
    technician_id INTEGER NOT NULL,
    test_id INTEGER NOT NULL,
    test_date TEXT NOT NULL,
    hours_spent REAL,
    result TEXT NOT NULL,

    FOREIGN KEY (plane_id)
        REFERENCES airplanes(plane_id),

    FOREIGN KEY (technician_id)
        REFERENCES technicians(technician_id),

    FOREIGN KEY (test_id)
        REFERENCES tests(test_id)
);

CREATE TABLE technician_expertise (
    technician_id INTEGER NOT NULL,
    model_id INTEGER NOT NULL,

    PRIMARY KEY (technician_id, model_id),

    FOREIGN KEY (technician_id)
        REFERENCES technicians(technician_id),

    FOREIGN KEY (model_id)
        REFERENCES plane_models(model_id)
);

CREATE TABLE airlines (
    airline_id INTEGER PRIMARY KEY AUTOINCREMENT,
    airline_name TEXT NOT NULL,
    country TEXT NOT NULL,
    contact_phone TEXT
);

CREATE TABLE flights (
    flight_id INTEGER PRIMARY KEY AUTOINCREMENT,
    flight_number TEXT UNIQUE NOT NULL,
    airline_id INTEGER NOT NULL,
    plane_id INTEGER NOT NULL,
    departure_airport TEXT NOT NULL,
    arrival_airport TEXT NOT NULL,
    departure_time TEXT NOT NULL,
    arrival_time TEXT NOT NULL,
    flight_status TEXT NOT NULL,

    FOREIGN KEY (airline_id)
        REFERENCES airlines(airline_id),

    FOREIGN KEY (plane_id)
        REFERENCES airplanes(plane_id)
);
