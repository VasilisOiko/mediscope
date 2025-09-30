-- ==========================
-- Users (system accounts)
-- ==========================
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    user_type VARCHAR(20) NOT NULL, -- admin, coop_user, pharma_user, etc.
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    soft_deleted BOOLEAN DEFAULT FALSE
);

-- ==========================
-- Cooperatives (wholesalers)
-- ==========================
CREATE TABLE cooperatives (
    coop_id SERIAL PRIMARY KEY,
    initials VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    street_address VARCHAR(150),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code CHAR(5),
    country VARCHAR(50) DEFAULT 'Greece',
    contact_person VARCHAR(100),
    user_id INT REFERENCES users(user_id) ON DELETE SET NULL, -- preserve cooperative if user deleted
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    soft_deleted BOOLEAN DEFAULT FALSE
);

-- ==========================
-- Pharmacies (retailers)
-- ==========================
CREATE TABLE pharmacies (
    pharmacy_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    street_address VARCHAR(150),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code CHAR(5),
    country VARCHAR(50) DEFAULT 'Greece',
    contact_person VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    soft_deleted BOOLEAN DEFAULT FALSE
);

-- ==========================
-- Pharmaceutical Companies (analytics recipients)
-- ==========================
CREATE TABLE pharma_companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    official_name VARCHAR(200) NOT NULL,
    contact_person VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(30),
    user_id INT REFERENCES users(user_id) ON DELETE SET NULL, -- preserve company if user deleted
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    soft_deleted BOOLEAN DEFAULT FALSE
);

-- ==========================
-- Medicines
-- ==========================
CREATE TABLE medicines (
    medicine_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    barcode VARCHAR(50) UNIQUE,
    category VARCHAR(100),
    subcategory VARCHAR(100),
    dosage VARCHAR(50),
    manufacturer VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    soft_deleted BOOLEAN DEFAULT FALSE
);

-- ==========================
-- Parapharmaceutical Products
-- ==========================
CREATE TABLE parapharmaceuticals (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    barcode VARCHAR(50) UNIQUE,
    category VARCHAR(100),
    subcategory VARCHAR(100),
    dosage VARCHAR(50),
    manufacturer VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    soft_deleted BOOLEAN DEFAULT FALSE
);

-- ==========================
-- Wholesale Transactions (coop -> pharmacy)
-- ==========================
CREATE TABLE wholesale_transactions (
    transaction_id SERIAL PRIMARY KEY,
    coop_id INT REFERENCES cooperatives(coop_id) ON DELETE RESTRICT,   -- cannot delete coop with sales
    pharmacy_id INT REFERENCES pharmacies(pharmacy_id) ON DELETE RESTRICT, -- cannot delete pharmacy with sales
    product_type VARCHAR(20) NOT NULL CHECK (product_type IN ('medicine','parapharma')),
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    soft_deleted BOOLEAN DEFAULT FALSE
);

-- ==========================
-- Retail Transactions (pharmacy -> consumer)
-- ==========================
CREATE TABLE retail_transactions (
    transaction_id SERIAL PRIMARY KEY,
    pharmacy_id INT REFERENCES pharmacies(pharmacy_id) ON DELETE RESTRICT, -- cannot delete pharmacy with sales
    product_type VARCHAR(20) NOT NULL CHECK (product_type IN ('medicine','parapharma')),
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    price NUMERIC(10,2) NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    soft_deleted BOOLEAN DEFAULT FALSE
);
