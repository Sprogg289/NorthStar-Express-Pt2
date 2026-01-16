CREATE TABLE Companies (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    company_type VARCHAR(50),
    owner_id INT,
    slogan VARCHAR(255),
    members_count INT,
    avatar_url VARCHAR(255),
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE Jobs (
    id INT PRIMARY KEY,
    company_id INT,
    driver_id INT,
    status VARCHAR(50),
    total_revenue DECIMAL(10, 2),
    cargo_mass DECIMAL(10, 2),
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (company_id) REFERENCES Companies(id)
);

CREATE TABLE Events (
    id INT PRIMARY KEY,
    company_id INT,
    event_type VARCHAR(50),
    meetup_date TIMESTAMP,
    start_date TIMESTAMP,
    end_date TIMESTAMP,
    information TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (company_id) REFERENCES Companies(id)
);