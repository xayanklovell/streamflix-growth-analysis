-- ============================================================
-- StreamFlix SQL Project 2 (Intermediate) — Database Setup
-- Run this WHOLE file first in sqliteonline.com before anything else.
-- It also works in MySQL with tiny tweaks (noted in the brief).
--
-- This is a BIGGER, time-based version of the StreamFlix data you
-- already know. It has signup dates, a monthly payments table, and
-- viewing history spread across several months — so you can practise
-- window functions, date logic and running totals on realistic data.
--
-- Some data is deliberately messy or incomplete (missing values,
-- inconsistent text). Handling that is part of the job.
-- ============================================================

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS views;
DROP TABLE IF EXISTS shows;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id        INTEGER PRIMARY KEY,
    full_name      TEXT,
    country        TEXT,
    age            INTEGER,
    plan           TEXT,          -- Basic / Standard / Premium
    monthly_price  INTEGER,       -- price in Rand
    signup_date    TEXT,          -- YYYY-MM-DD
    is_active      INTEGER,       -- 1 active, 0 cancelled
    cancel_date    TEXT           -- NULL if still active
);

CREATE TABLE shows (
    show_id     INTEGER PRIMARY KEY,
    title       TEXT,
    genre       TEXT,
    release_year INTEGER,
    rating      REAL,             -- out of 10, may be NULL
    duration_min INTEGER
);

CREATE TABLE views (
    view_id        INTEGER PRIMARY KEY,
    user_id        INTEGER,
    show_id        INTEGER,
    watch_date     TEXT,          -- YYYY-MM-DD
    minutes_watched INTEGER,
    device         TEXT
);

CREATE TABLE payments (
    payment_id   INTEGER PRIMARY KEY,
    user_id      INTEGER,
    pay_date     TEXT,            -- YYYY-MM-DD (one row per month paid)
    amount       INTEGER
);

-- ===== USERS (20) =====
INSERT INTO users VALUES (1, 'Thabo Nkosi', 'South Africa', 34, 'Premium', 199, '2026-01-05', 1, NULL);
INSERT INTO users VALUES (2, 'Lerato Mokoena', 'South Africa', NULL, 'Basic', 99, '2026-01-12', 1, NULL);
INSERT INTO users VALUES (3, 'Sipho Dlamini', 'south africa', 29, 'Standard', 149, '2026-01-20', 0, '2026-04-15');
INSERT INTO users VALUES (4, 'Naledi Khumalo', 'South Africa', 41, 'Premium', 199, '2026-02-02', 1, NULL);
INSERT INTO users VALUES (5, 'Chidi Okafor', 'Nigeria', 26, 'Standard', 149, '2026-02-10', 1, NULL);
INSERT INTO users VALUES (6, 'Kagiso Molefe', 'South Africa', NULL, 'Basic', 99, '2026-02-18', 0, '2026-05-01');
INSERT INTO users VALUES (7, 'Zinhle Ndlovu', 'South Africa', 37, 'Premium', 199, '2026-02-25', 1, NULL);
INSERT INTO users VALUES (8, 'Tshepo Maseko', 'South Africa', 23, 'Basic', 99, '2026-03-03', 0, '2026-03-28');
INSERT INTO users VALUES (9, 'Amara Eze', 'Nigeria', 31, 'Standard', 149, '2026-03-09', 1, NULL);
INSERT INTO users VALUES (10, 'David Mwangi', 'Kenya', NULL, 'Premium', 199, '2026-03-15', 1, NULL);
INSERT INTO users VALUES (11, 'Fatima Bello', 'Nigeria', 45, 'Standard', 149, '2026-03-22', 1, NULL);
INSERT INTO users VALUES (12, 'Lebo Sithole', 'South Africa', 28, 'Basic', 99, '2026-04-01', 0, '2026-06-10');
INSERT INTO users VALUES (13, 'Grace Wanjiru', 'Kenya', 33, 'Premium', 199, '2026-04-08', 1, NULL);
INSERT INTO users VALUES (14, 'Ayanda Zulu', 'South Africa', 39, 'Standard', 149, '2026-04-14', 1, NULL);
INSERT INTO users VALUES (15, 'Emeka Nwosu', 'Nigeria', 27, 'Basic', 99, '2026-04-21', 1, NULL);
INSERT INTO users VALUES (16, 'Palesa Moloi', 'South Africa', 30, 'Premium', 199, '2026-05-02', 1, NULL);
INSERT INTO users VALUES (17, 'Juma Otieno', 'Kenya', 36, 'Standard', 149, '2026-05-11', 1, NULL);
INSERT INTO users VALUES (18, 'Nomsa Khoza', 'SOUTH AFRICA', 24, 'Basic', 99, '2026-05-19', 0, '2026-06-20');
INSERT INTO users VALUES (19, 'Tunde Adeyemi', 'Nigeria', 42, 'Premium', 199, '2026-05-27', 1, NULL);
INSERT INTO users VALUES (20, 'Sarah Njoroge', 'Kenya', NULL, 'Standard', 149, '2026-06-03', 1, NULL);

-- ===== SHOWS (14) =====
INSERT INTO shows VALUES (101, 'Township Tales', 'Drama', 2025, '8.4', 50);
INSERT INTO shows VALUES (102, 'Savanna Kings', 'Documentary', 2024, '7.9', 55);
INSERT INTO shows VALUES (103, 'Lagos Nights', 'Drama', 2026, '8.8', 48);
INSERT INTO shows VALUES (104, 'Code Red', 'Thriller', 2025, '7.2', 52);
INSERT INTO shows VALUES (105, 'Mama''s Kitchen', 'Comedy', 2023, '6.8', 30);
INSERT INTO shows VALUES (106, 'Desert Run', 'Thriller', 2026, '8.1', 47);
INSERT INTO shows VALUES (107, 'The Last Goal', 'Drama', 2024, '8.6', 60);
INSERT INTO shows VALUES (108, 'Market Day', 'Documentary', 2026, NULL, 40);
INSERT INTO shows VALUES (109, 'Jozi Beats', 'Comedy', 2025, '7.0', 33);
INSERT INTO shows VALUES (110, 'Nairobi Heights', 'Drama', 2026, '8.9', 51);
INSERT INTO shows VALUES (111, 'Cyber Hunt', 'Thriller', 2025, '7.6', 49);
INSERT INTO shows VALUES (112, 'Family Ties', 'Comedy', 2024, '6.5', 29);
INSERT INTO shows VALUES (113, 'Ocean Deep', 'Documentary', 2025, '8.2', 45);
INSERT INTO shows VALUES (114, 'Night Shift', 'Thriller', 2026, '7.8', 53);

-- ===== PAYMENTS (one row per paid month, 69 rows) =====
INSERT INTO payments VALUES (1, 1, '2026-01-01', 199);
INSERT INTO payments VALUES (2, 1, '2026-02-01', 199);
INSERT INTO payments VALUES (3, 1, '2026-03-01', 199);
INSERT INTO payments VALUES (4, 1, '2026-04-01', 199);
INSERT INTO payments VALUES (5, 1, '2026-05-01', 199);
INSERT INTO payments VALUES (6, 1, '2026-06-01', 199);
INSERT INTO payments VALUES (7, 2, '2026-01-01', 99);
INSERT INTO payments VALUES (8, 2, '2026-02-01', 99);
INSERT INTO payments VALUES (9, 2, '2026-03-01', 99);
INSERT INTO payments VALUES (10, 2, '2026-04-01', 99);
INSERT INTO payments VALUES (11, 2, '2026-05-01', 99);
INSERT INTO payments VALUES (12, 2, '2026-06-01', 99);
INSERT INTO payments VALUES (13, 3, '2026-01-01', 149);
INSERT INTO payments VALUES (14, 3, '2026-02-01', 149);
INSERT INTO payments VALUES (15, 3, '2026-03-01', 149);
INSERT INTO payments VALUES (16, 3, '2026-04-01', 149);
INSERT INTO payments VALUES (17, 4, '2026-02-01', 199);
INSERT INTO payments VALUES (18, 4, '2026-03-01', 199);
INSERT INTO payments VALUES (19, 4, '2026-04-01', 199);
INSERT INTO payments VALUES (20, 4, '2026-05-01', 199);
INSERT INTO payments VALUES (21, 4, '2026-06-01', 199);
INSERT INTO payments VALUES (22, 5, '2026-02-01', 149);
INSERT INTO payments VALUES (23, 5, '2026-03-01', 149);
INSERT INTO payments VALUES (24, 5, '2026-04-01', 149);
INSERT INTO payments VALUES (25, 5, '2026-05-01', 149);
INSERT INTO payments VALUES (26, 5, '2026-06-01', 149);
INSERT INTO payments VALUES (27, 6, '2026-02-01', 99);
INSERT INTO payments VALUES (28, 6, '2026-03-01', 99);
INSERT INTO payments VALUES (29, 6, '2026-04-01', 99);
INSERT INTO payments VALUES (30, 6, '2026-05-01', 99);
INSERT INTO payments VALUES (31, 7, '2026-02-01', 199);
INSERT INTO payments VALUES (32, 7, '2026-03-01', 199);
INSERT INTO payments VALUES (33, 7, '2026-04-01', 199);
INSERT INTO payments VALUES (34, 7, '2026-05-01', 199);
INSERT INTO payments VALUES (35, 7, '2026-06-01', 199);
INSERT INTO payments VALUES (36, 8, '2026-03-01', 99);
INSERT INTO payments VALUES (37, 9, '2026-03-01', 149);
INSERT INTO payments VALUES (38, 9, '2026-04-01', 149);
INSERT INTO payments VALUES (39, 9, '2026-05-01', 149);
INSERT INTO payments VALUES (40, 9, '2026-06-01', 149);
INSERT INTO payments VALUES (41, 10, '2026-03-01', 199);
INSERT INTO payments VALUES (42, 10, '2026-04-01', 199);
INSERT INTO payments VALUES (43, 10, '2026-05-01', 199);
INSERT INTO payments VALUES (44, 10, '2026-06-01', 199);
INSERT INTO payments VALUES (45, 11, '2026-03-01', 149);
INSERT INTO payments VALUES (46, 11, '2026-04-01', 149);
INSERT INTO payments VALUES (47, 11, '2026-05-01', 149);
INSERT INTO payments VALUES (48, 11, '2026-06-01', 149);
INSERT INTO payments VALUES (49, 12, '2026-04-01', 99);
INSERT INTO payments VALUES (50, 12, '2026-05-01', 99);
INSERT INTO payments VALUES (51, 12, '2026-06-01', 99);
INSERT INTO payments VALUES (52, 13, '2026-04-01', 199);
INSERT INTO payments VALUES (53, 13, '2026-05-01', 199);
INSERT INTO payments VALUES (54, 13, '2026-06-01', 199);
INSERT INTO payments VALUES (55, 14, '2026-04-01', 149);
INSERT INTO payments VALUES (56, 14, '2026-05-01', 149);
INSERT INTO payments VALUES (57, 14, '2026-06-01', 149);
INSERT INTO payments VALUES (58, 15, '2026-04-01', 99);
INSERT INTO payments VALUES (59, 15, '2026-05-01', 99);
INSERT INTO payments VALUES (60, 15, '2026-06-01', 99);
INSERT INTO payments VALUES (61, 16, '2026-05-01', 199);
INSERT INTO payments VALUES (62, 16, '2026-06-01', 199);
INSERT INTO payments VALUES (63, 17, '2026-05-01', 149);
INSERT INTO payments VALUES (64, 17, '2026-06-01', 149);
INSERT INTO payments VALUES (65, 18, '2026-05-01', 99);
INSERT INTO payments VALUES (66, 18, '2026-06-01', 99);
INSERT INTO payments VALUES (67, 19, '2026-05-01', 199);
INSERT INTO payments VALUES (68, 19, '2026-06-01', 199);
INSERT INTO payments VALUES (69, 20, '2026-06-01', 149);

-- ===== VIEWS (120 rows, dated) =====
INSERT INTO views VALUES (1, 1, 113, '2026-01-06', 40, 'Laptop');
INSERT INTO views VALUES (2, 1, 112, '2026-01-11', 22, 'Mobile');
INSERT INTO views VALUES (3, 3, 114, '2026-01-30', 39, 'TV');
INSERT INTO views VALUES (4, 3, 107, '2026-02-01', 45, 'Laptop');
INSERT INTO views VALUES (5, 2, 102, '2026-02-07', 36, 'Laptop');
INSERT INTO views VALUES (6, 3, 106, '2026-02-09', 47, 'Laptop');
INSERT INTO views VALUES (7, 3, 111, '2026-02-15', 36, 'Mobile');
INSERT INTO views VALUES (8, 4, 104, '2026-02-16', 49, 'Tablet');
INSERT INTO views VALUES (9, 1, 108, '2026-03-02', 19, 'Laptop');
INSERT INTO views VALUES (10, 4, 104, '2026-03-09', 41, 'Tablet');
INSERT INTO views VALUES (11, 4, 109, '2026-03-09', 15, 'Mobile');
INSERT INTO views VALUES (12, 4, 111, '2026-03-13', 39, 'TV');
INSERT INTO views VALUES (13, 7, 111, '2026-03-13', 26, 'Laptop');
INSERT INTO views VALUES (14, 1, 103, '2026-03-17', 24, 'TV');
INSERT INTO views VALUES (15, 10, 107, '2026-03-22', 45, 'Mobile');
INSERT INTO views VALUES (16, 11, 107, '2026-03-22', 45, 'Tablet');
INSERT INTO views VALUES (17, 10, 109, '2026-03-24', 27, 'TV');
INSERT INTO views VALUES (18, 7, 101, '2026-03-27', 26, 'TV');
INSERT INTO views VALUES (19, 10, 111, '2026-03-27', 40, 'Tablet');
INSERT INTO views VALUES (20, 3, 112, '2026-03-29', 23, 'Laptop');
INSERT INTO views VALUES (21, 11, 103, '2026-03-29', 38, 'Tablet');
INSERT INTO views VALUES (22, 11, 113, '2026-04-02', 45, 'TV');
INSERT INTO views VALUES (23, 3, 111, '2026-04-07', 49, 'TV');
INSERT INTO views VALUES (24, 9, 102, '2026-04-07', 44, 'Mobile');
INSERT INTO views VALUES (25, 12, 110, '2026-04-09', 51, 'Tablet');
INSERT INTO views VALUES (26, 13, 108, '2026-04-09', 24, 'Mobile');
INSERT INTO views VALUES (27, 11, 104, '2026-04-10', 33, 'Mobile');
INSERT INTO views VALUES (28, 3, 112, '2026-04-11', 29, 'TV');
INSERT INTO views VALUES (29, 4, 102, '2026-04-11', 26, 'TV');
INSERT INTO views VALUES (30, 11, 107, '2026-04-12', 39, 'Tablet');
INSERT INTO views VALUES (31, 7, 113, '2026-04-13', 30, 'TV');
INSERT INTO views VALUES (32, 10, 113, '2026-04-15', 26, 'Mobile');
INSERT INTO views VALUES (33, 10, 104, '2026-04-15', 23, 'TV');
INSERT INTO views VALUES (34, 10, 114, '2026-04-15', 47, 'Mobile');
INSERT INTO views VALUES (35, 13, 109, '2026-04-17', 20, 'TV');
INSERT INTO views VALUES (36, 9, 101, '2026-04-21', 42, 'TV');
INSERT INTO views VALUES (37, 5, 107, '2026-04-26', 60, 'TV');
INSERT INTO views VALUES (38, 11, 107, '2026-04-27', 60, 'Tablet');
INSERT INTO views VALUES (39, 15, 102, '2026-04-27', 24, 'Tablet');
INSERT INTO views VALUES (40, 7, 101, '2026-04-28', 29, 'Mobile');
INSERT INTO views VALUES (41, 9, 111, '2026-04-29', 32, 'Laptop');
INSERT INTO views VALUES (42, 10, 107, '2026-04-29', 27, 'Mobile');
INSERT INTO views VALUES (43, 14, 105, '2026-05-01', 26, 'TV');
INSERT INTO views VALUES (44, 7, 114, '2026-05-03', 44, 'Tablet');
INSERT INTO views VALUES (45, 9, 109, '2026-05-04', 21, 'Mobile');
INSERT INTO views VALUES (46, 7, 113, '2026-05-05', 45, 'Laptop');
INSERT INTO views VALUES (47, 13, 105, '2026-05-08', 16, 'Laptop');
INSERT INTO views VALUES (48, 2, 109, '2026-05-09', 33, 'Mobile');
INSERT INTO views VALUES (49, 15, 109, '2026-05-10', 26, 'Mobile');
INSERT INTO views VALUES (50, 13, 104, '2026-05-11', 48, 'Laptop');
INSERT INTO views VALUES (51, 15, 112, '2026-05-11', 23, 'Tablet');
INSERT INTO views VALUES (52, 1, 110, '2026-05-14', 41, 'Mobile');
INSERT INTO views VALUES (53, 4, 106, '2026-05-15', 25, 'TV');
INSERT INTO views VALUES (54, 9, 113, '2026-05-17', 35, 'Laptop');
INSERT INTO views VALUES (55, 14, 105, '2026-05-18', 25, 'TV');
INSERT INTO views VALUES (56, 16, 103, '2026-05-19', 39, 'Mobile');
INSERT INTO views VALUES (57, 4, 110, '2026-05-21', 50, 'Tablet');
INSERT INTO views VALUES (58, 10, 108, '2026-05-22', 35, 'Tablet');
INSERT INTO views VALUES (59, 9, 104, '2026-05-23', 52, 'Mobile');
INSERT INTO views VALUES (60, 10, 103, '2026-05-23', 48, 'Tablet');
INSERT INTO views VALUES (61, 16, 113, '2026-05-24', 42, 'Tablet');
INSERT INTO views VALUES (62, 16, 113, '2026-05-25', 39, 'Mobile');
INSERT INTO views VALUES (63, 17, 101, '2026-05-25', 50, 'TV');
INSERT INTO views VALUES (64, 15, 101, '2026-05-26', 50, 'Laptop');
INSERT INTO views VALUES (65, 14, 104, '2026-05-27', 33, 'Tablet');
INSERT INTO views VALUES (66, 17, 103, '2026-05-27', 33, 'Laptop');
INSERT INTO views VALUES (67, 19, 109, '2026-05-27', 28, 'TV');
INSERT INTO views VALUES (68, 1, 104, '2026-05-28', 38, 'Tablet');
INSERT INTO views VALUES (69, 4, 103, '2026-05-30', 48, 'Laptop');
INSERT INTO views VALUES (70, 11, 102, '2026-05-31', 55, 'Mobile');
INSERT INTO views VALUES (71, 14, 105, '2026-05-31', 28, 'TV');
INSERT INTO views VALUES (72, 12, 109, '2026-06-01', 33, 'Mobile');
INSERT INTO views VALUES (73, 2, 105, '2026-06-02', 30, 'Laptop');
INSERT INTO views VALUES (74, 17, 111, '2026-06-02', 42, 'Tablet');
INSERT INTO views VALUES (75, 19, 110, '2026-06-02', 25, 'Laptop');
INSERT INTO views VALUES (76, 1, 107, '2026-06-05', 53, 'TV');
INSERT INTO views VALUES (77, 12, 102, '2026-06-05', 37, 'TV');
INSERT INTO views VALUES (78, 13, 106, '2026-06-05', 46, 'Mobile');
INSERT INTO views VALUES (79, 17, 106, '2026-06-05', 36, 'Laptop');
INSERT INTO views VALUES (80, 5, 101, '2026-06-06', 50, 'Laptop');
INSERT INTO views VALUES (81, 2, 104, '2026-06-08', 40, 'TV');
INSERT INTO views VALUES (82, 16, 109, '2026-06-08', 28, 'Laptop');
INSERT INTO views VALUES (83, 7, 102, '2026-06-09', 42, 'TV');
INSERT INTO views VALUES (84, 10, 111, '2026-06-09', 49, 'Mobile');
INSERT INTO views VALUES (85, 14, 114, '2026-06-09', 33, 'Mobile');
INSERT INTO views VALUES (86, 17, 106, '2026-06-09', 31, 'TV');
INSERT INTO views VALUES (87, 16, 112, '2026-06-10', 29, 'TV');
INSERT INTO views VALUES (88, 13, 105, '2026-06-11', 27, 'Mobile');
INSERT INTO views VALUES (89, 19, 109, '2026-06-14', 32, 'TV');
INSERT INTO views VALUES (90, 2, 105, '2026-06-15', 27, 'Mobile');
INSERT INTO views VALUES (91, 19, 109, '2026-06-15', 23, 'Tablet');
INSERT INTO views VALUES (92, 20, 109, '2026-06-15', 29, 'TV');
INSERT INTO views VALUES (93, 19, 111, '2026-06-16', 45, 'Mobile');
INSERT INTO views VALUES (94, 20, 111, '2026-06-16', 49, 'TV');
INSERT INTO views VALUES (95, 20, 113, '2026-06-16', 29, 'Laptop');
INSERT INTO views VALUES (96, 4, 105, '2026-06-17', 26, 'Mobile');
INSERT INTO views VALUES (97, 7, 110, '2026-06-17', 44, 'Tablet');
INSERT INTO views VALUES (98, 20, 108, '2026-06-17', 26, 'Tablet');
INSERT INTO views VALUES (99, 5, 113, '2026-06-18', 30, 'TV');
INSERT INTO views VALUES (100, 5, 102, '2026-06-19', 50, 'TV');
INSERT INTO views VALUES (101, 13, 104, '2026-06-19', 50, 'Mobile');
INSERT INTO views VALUES (102, 19, 107, '2026-06-19', 60, 'Laptop');
INSERT INTO views VALUES (103, 19, 110, '2026-06-20', 41, 'Tablet');
INSERT INTO views VALUES (104, 16, 107, '2026-06-21', 51, 'TV');
INSERT INTO views VALUES (105, 16, 113, '2026-06-22', 45, 'TV');
INSERT INTO views VALUES (106, 20, 110, '2026-06-22', 35, 'Laptop');
INSERT INTO views VALUES (107, 7, 106, '2026-06-23', 47, 'Laptop');
INSERT INTO views VALUES (108, 14, 105, '2026-06-23', 22, 'Mobile');
INSERT INTO views VALUES (109, 17, 114, '2026-06-23', 17, 'Mobile');
INSERT INTO views VALUES (110, 19, 110, '2026-06-23', 47, 'Mobile');
INSERT INTO views VALUES (111, 11, 106, '2026-06-25', 47, 'Mobile');
INSERT INTO views VALUES (112, 16, 108, '2026-06-25', 28, 'TV');
INSERT INTO views VALUES (113, 13, 102, '2026-06-26', 31, 'Laptop');
INSERT INTO views VALUES (114, 1, 112, '2026-06-27', 27, 'Mobile');
INSERT INTO views VALUES (115, 4, 112, '2026-06-27', 19, 'Tablet');
INSERT INTO views VALUES (116, 5, 113, '2026-06-27', 34, 'Mobile');
INSERT INTO views VALUES (117, 16, 107, '2026-06-27', 60, 'Laptop');
INSERT INTO views VALUES (118, 16, 106, '2026-06-28', 39, 'Mobile');
INSERT INTO views VALUES (119, 20, 113, '2026-06-28', 38, 'TV');
INSERT INTO views VALUES (120, 15, 112, '2026-06-30', 22, 'Mobile');
