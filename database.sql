CREATE DATABASE IF NOT EXISTS waste_management;
USE waste_management;

CREATE TABLE waste_bins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(255) NOT NULL,
    capacity DECIMAL(5,2) NOT NULL,
    current_level DECIMAL(5,2) NOT NULL,
    status ENUM('EMPTY', 'PARTIAL', 'FULL', 'OVERFLOW') DEFAULT 'EMPTY',
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE alerts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    bin_id INT,
    alert_type VARCHAR(100),
    message TEXT,
    alert_level ENUM('LOW', 'MEDIUM', 'HIGH') DEFAULT 'MEDIUM',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    resolved BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (bin_id) REFERENCES waste_bins(id)
);

INSERT INTO waste_bins (location, capacity, current_level, status) VALUES
('Main Gate', 100.00, 25.50, 'PARTIAL'),
('Park Area', 100.00, 85.00, 'FULL'),
('Cafeteria', 100.00, 95.50, 'OVERFLOW'),
('Library', 100.00, 15.00, 'EMPTY'),
('Sports Complex', 100.00, 45.00, 'PARTIAL');
