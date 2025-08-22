-- Create users table
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Enable pgcrypto extension
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- Insert initial user with hashed password
INSERT INTO users (username, email, password)
SELECT 'john_doe', 'john@example.com', crypt('mysecretpassword', gen_salt('bf'))
WHERE NOT EXISTS (SELECT 1 FROM users WHERE email = 'john@example.com');