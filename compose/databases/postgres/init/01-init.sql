-- PostgreSQL Sample Initialization Script
-- Files in /docker-entrypoint-initdb.d execute in alphabetical order on first boot

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

CREATE TABLE IF NOT EXISTS users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (email, full_name) VALUES
    ('admin@example.com', 'System Admin'),
    ('developer@example.com', 'Dev User')
ON CONFLICT (email) DO NOTHING;
