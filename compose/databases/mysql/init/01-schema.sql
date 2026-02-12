-- Sample initialization script
-- Any .sql or .sh files in this directory are executed on first container start

CREATE TABLE IF NOT EXISTS students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO students (name, department) VALUES
    ('Alice Smith', 'CSE'),
    ('Bob Johnson', 'ECE'),
    ('Charlie Brown', 'MECH');
