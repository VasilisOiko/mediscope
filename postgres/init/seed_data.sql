-- ==========================
-- Users
-- ==========================
INSERT INTO users (username, password_hash, email, user_type)
VALUES
('admin', 'hash_admin', 'admin@example.com', 'admin'),
('coop_user1', 'hash_coop1', 'coop1@example.com', 'coop_user'),
('coop_user2', 'hash_coop2', 'coop2@example.com', 'coop_user'),
('pharma_user1', 'hash_pharma1', 'pharma1@example.com', 'pharma_user'),
('pharma_user2', 'hash_pharma2', 'pharma2@example.com', 'pharma_user');

-- ==========================
-- Cooperatives
-- ==========================
INSERT INTO cooperatives (initials, name, street_address, city, region, postal_code, contact_person, user_id)
VALUES
('HC1', 'Health Cooperative 1', '123 Main St', 'Athens', 'Attica', '11521', 'John Doe', 2),
('HC2', 'Health Cooperative 2', '45 Elm St', 'Thessaloniki', 'Central Macedonia', '54636', 'Jane Smith', 3);

-- ==========================
-- Pharmacies
-- ==========================
INSERT INTO pharmacies (name, street_address, city, region, postal_code, contact_person)
VALUES
('Pharmacy A', '12 Maple Ave', 'Athens', 'Attica', '11522', 'Alice Brown'),
('Pharmacy B', '34 Oak St', 'Thessaloniki', 'Central Macedonia', '54637', 'Bob Green');

-- ==========================
-- Pharmaceutical Companies
-- ==========================
INSERT INTO pharma_companies (name, official_name, contact_person, email, phone, user_id)
VALUES
('PharmaCorp', 'PharmaCorp Ltd', 'Clara White', 'contact@pharmacorp.com', '+30 210 1234567', NULL),
('MediLife', 'MediLife S.A.', 'David Black', 'info@medilife.gr', '+30 2310 987654', NULL);

-- ==========================
-- Medicines
-- ==========================
INSERT INTO medicines (name, barcode, category, subcategory, dosage, manufacturer)
VALUES
('Paracetamol 500mg', '1234567890123', 'Analgesic', 'Pain Relief', '500mg', 'Pharma Inc'),
('Ibuprofen 200mg', '1234567890456', 'Analgesic', 'Anti-inflammatory', '200mg', 'Health Pharma'),
('Amoxicillin 500mg', '1234567890789', 'Antibiotic', 'Penicillin', '500mg', 'BioMed');

-- ==========================
-- Parapharmaceutical Products
-- ==========================
INSERT INTO parapharmaceuticals (name, barcode, category, subcategory, dosage, manufacturer)
VALUES
('Vitamin C 1000mg', '9876543210123', 'Vitamin', 'Supplement', '1000mg', 'Nutra Inc'),
('Omega 3 Capsules', '9876543210456', 'Supplement', 'Omega 3', '1000mg', 'Nutra Inc'),
('Zinc Lozenges', '9876543210789', 'Supplement', 'Mineral', '25mg', 'Health Supplements');

-- ==========================
-- Wholesale Transactions (coop -> pharmacy)
-- ==========================
INSERT INTO wholesale_transactions (coop_id, pharmacy_id, product_type, product_id, quantity, price, transaction_date)
VALUES
(1, 1, 'medicine', 1, 100, 50.00, '2025-09-01 10:30:00'),
(1, 1, 'medicine', 2, 200, 120.00, '2025-09-05 14:45:00'),
(2, 2, 'parapharma', 4, 150, 75.00, '2025-08-28 09:15:00'),
(2, 2, 'parapharma', 5, 300, 150.00, '2025-09-12 16:20:00'),
(1, 2, 'medicine', 3, 50, 60.00, '2025-09-20 11:00:00');

-- ==========================
-- Retail Transactions (pharmacy -> consumer)
-- ==========================
INSERT INTO retail_transactions (pharmacy_id, product_type, product_id, quantity, price, transaction_date)
VALUES
(1, 'medicine', 1, 10, 6.00, '2025-09-02 12:00:00'),
(1, 'medicine', 2, 20, 15.00, '2025-09-06 15:30:00'),
(2, 'parapharma', 4, 25, 20.00, '2025-09-01 10:00:00'),
(2, 'parapharma', 5, 30, 18.00, '2025-09-13 13:20:00'),
(1, 'medicine', 3, 5, 7.50, '2025-09-21 09:45:00');

