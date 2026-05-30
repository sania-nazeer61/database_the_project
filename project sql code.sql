create database project;
use project;

-- Tables
CREATE TABLE ADDRESS (
    address_id INT PRIMARY KEY,
    street_number VARCHAR(20),
    street_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50)
);

CREATE TABLE CONTACT_INFO (
    contact_id INT PRIMARY KEY,
    email VARCHAR(100),
    phone VARCHAR(20),
    address_id INT,
    FOREIGN KEY (address_id) REFERENCES ADDRESS(address_id)
);

CREATE TABLE CREDIT_CARD (
    card_id INT PRIMARY KEY,
    card_number VARCHAR(20),
    owner_name VARCHAR(100),
    expiry_date DATE
);

CREATE TABLE USER_ACCOUNT (
    username VARCHAR(50) PRIMARY KEY,
    password VARCHAR(100),
    name VARCHAR(100),
    contact_id INT,
    card_id INT,
    FOREIGN KEY (contact_id) REFERENCES CONTACT_INFO(contact_id),
    FOREIGN KEY (card_id) REFERENCES CREDIT_CARD(card_id)
);

CREATE TABLE SELLER (
    seller_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    rating DECIMAL(3,2),
    join_date DATE,
    FOREIGN KEY (username) REFERENCES USER_ACCOUNT(username)
);

CREATE TABLE BUYER (
    buyer_id INT PRIMARY KEY,
    username VARCHAR(50) UNIQUE,
    rating DECIMAL(3,2),
    join_date DATE,
    FOREIGN KEY (username) REFERENCES USER_ACCOUNT(username)
);

CREATE TABLE PICTURE (
    picture_id INT PRIMARY KEY,
    image_url VARCHAR(255),
    item_id INT  
);

CREATE TABLE ITEM (
    item_id INT PRIMARY KEY,
    name VARCHAR(100),
    item_condition VARCHAR(20),
    initial_price DECIMAL(10,2),
    description TEXT,
    quantity INT,
    start_time DATETIME,
    end_time DATETIME,
    seller_id INT,
    winner_buyer_id INT NULL,  
    winning_bid_id INT NULL,
    FOREIGN KEY (seller_id) REFERENCES SELLER(seller_id),
    FOREIGN KEY (winner_buyer_id) REFERENCES BUYER(buyer_id)
);

ALTER TABLE PICTURE ADD FOREIGN KEY (item_id) REFERENCES ITEM(item_id);

CREATE TABLE BID (
    bid_id INT PRIMARY KEY,
    amount DECIMAL(10,2),
    bid_time DATETIME,
    item_id INT,
    buyer_id INT,
    is_winner BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (item_id) REFERENCES ITEM(item_id),
    FOREIGN KEY (buyer_id) REFERENCES BUYER(buyer_id)
);

ALTER TABLE ITEM ADD FOREIGN KEY (winning_bid_id) REFERENCES BID(bid_id);

-- Sample Data
INSERT INTO ADDRESS VALUES
(1, '123', 'Main St', 'New York', 'NY'),
(2, '456', 'Oak Ave', 'Los Angeles', 'CA'),
(3, '789', 'Pine Rd', 'Chicago', 'IL'),
(4, '101', 'Maple Dr', 'Houston', 'TX'),
(5, '202', 'Cedar Ln', 'Phoenix', 'AZ'),
(6, '303', 'Birch Way', 'Philadelphia', 'PA'),
(7, '404', 'Elm St', 'San Antonio', 'TX'),
(8, '505', 'Ash Ave', 'San Diego', 'CA'),
(9, '606', 'Willow Rd', 'Dallas', 'TX'),
(10, '707', 'Spruce Dr', 'San Jose', 'CA'),
(11, '808', 'Fir Ln', 'Austin', 'TX'),
(12, '909', 'Redwood Way', 'Jacksonville', 'FL'),
(13, '111', 'Chestnut St', 'Fort Worth', 'TX'),
(14, '222', 'Sycamore Ave', 'Columbus', 'OH'),
(15, '333', 'Beech Rd', 'Charlotte', 'NC'),
(16, '444', 'Hickory Dr', 'Detroit', 'MI'),
(17, '555', 'Magnolia Ln', 'El Paso', 'TX'),
(18, '666', 'Dogwood Way', 'Memphis', 'TN'),
(19, '777', 'Laurel St', 'Boston', 'MA'),
(20, '888', 'Pecan Ave', 'Seattle', 'WA');

INSERT INTO CONTACT_INFO VALUES
(1, 'john.seller@gmail.com', '555-0101', 1),
(2, 'jane.buyer@gmail.com', '555-0102', 2),
(3, 'bob.seller@gmail.com', '555-0103', 3),
(4, 'alice.buyer@gmail.com', '555-0104', 4),
(5, 'charlie.seller@gmail.com', '555-0105', 5),
(6, 'diana.buyer@gmail.com', '555-0106', 6),
(7, 'eve.seller@gmail.com', '555-0107', 7),
(8, 'frank.buyer@gmail.com', '555-0108', 8),
(9, 'grace.seller@gmail.com', '555-0109', 9),
(10, 'henry.buyer@gmail.com', '555-0110', 10),
(11, 'iris.seller@gmail.com', '555-0111', 11),
(12, 'jack.buyer@gmail.com', '555-0112', 12),
(13, 'karen.seller@gmail.com', '555-0113', 13),
(14, 'leo.buyer@gmail.com', '555-0114', 14),
(15, 'mona.seller@gmail.com', '555-0115', 15),
(16, 'nick.buyer@gmail.com', '555-0116', 16),
(17, 'olivia.seller@gmail.com', '555-0117', 17),
(18, 'paul.buyer@gmail.com', '555-0118', 18),
(19, 'quinn.seller@gmail.com', '555-0119', 19),
(20, 'rose.buyer@gmail.com', '555-0120', 20);


INSERT INTO CREDIT_CARD VALUES
(1, '000000000000001', 'John Seller', '2025-12-31'),
(2, '000000000000002', 'Jane Buyer', '2026-06-30'),
(3, '000000000000003', 'Bob Seller', '2025-08-31'),
(4, '000000000000004', 'Alice Buyer', '2027-01-31'),
(5, '000000000000005', 'Charlie Seller', '2026-03-31'),
(6, '000000000000006', 'Diana Buyer', '2025-11-30'),
(7, '000000000000007', 'Eve Seller', '2027-07-31'),
(8, '000000000000008', 'Frank Buyer', '2026-09-30'),
(9, '000000000000009', 'Grace Seller', '2025-10-31'),
(10, '000000000000010', 'Henry Buyer', '2027-12-31'),
(11, '000000000000011', 'Iris Seller', '2026-05-31'),
(12, '000000000000012', 'Jack Buyer', '2025-04-30'),
(13, '000000000000013', 'Karen Seller', '2027-08-31'),
(14, '000000000000014', 'Leo Buyer', '2026-02-28'),
(15, '000000000000015', 'Mona Seller', '2025-09-30'),
(16, '000000000000016', 'Nick Buyer', '2027-11-30'),
(17, '000000000000017', 'Olivia Seller', '2026-07-31'),
(18, '000000000000018', 'Paul Buyer', '2025-12-31'),
(19, '000000000000019', 'Quinn Seller', '2027-03-31'),
(20, '000000000000020', 'Rose Buyer', '2026-10-31');

INSERT INTO USER_ACCOUNT VALUES
('john_seller', 'pass123', 'John Seller', 1, 1),
('jane_buyer', 'pass123', 'Jane Buyer', 2, 2),
('bob_seller', 'pass123', 'Bob Seller', 3, 3),
('alice_buyer', 'pass123', 'Alice Buyer', 4, 4),
('charlie_seller', 'pass123', 'Charlie Seller', 5, 5),
('diana_buyer', 'pass123', 'Diana Buyer', 6, 6),
('eve_seller', 'pass123', 'Eve Seller', 7, 7),
('frank_buyer', 'pass123', 'Frank Buyer', 8, 8),
('grace_seller', 'pass123', 'Grace Seller', 9, 9),
('henry_buyer', 'pass123', 'Henry Buyer', 10, 10),
('iris_seller', 'pass123', 'Iris Seller', 11, 11),
('jack_buyer', 'pass123', 'Jack Buyer', 12, 12),
('karen_seller', 'pass123', 'Karen Seller', 13, 13),
('leo_buyer', 'pass123', 'Leo Buyer', 14, 14),
('mona_seller', 'pass123', 'Mona Seller', 15, 15),
('nick_buyer', 'pass123', 'Nick Buyer', 16, 16),
('olivia_seller', 'pass123', 'Olivia Seller', 17, 17),
('paul_buyer', 'pass123', 'Paul Buyer', 18, 18),
('quinn_seller', 'pass123', 'Quinn Seller', 19, 19),
('rose_buyer', 'pass123', 'Rose Buyer', 20, 20);

INSERT INTO SELLER VALUES
(1, 'john_seller', 4.8, '2023-01-15'),
(2, 'bob_seller', 4.9, '2023-02-20'),
(3, 'charlie_seller', 4.7, '2023-03-10'),
(4, 'eve_seller', 4.6, '2023-04-05'),
(5, 'grace_seller', 4.9, '2023-05-12'),
(6, 'iris_seller', 4.5, '2023-06-18'),
(7, 'karen_seller', 4.8, '2023-07-22'),
(8, 'mona_seller', 4.7, '2023-08-30'),
(9, 'olivia_seller', 4.9, '2023-09-14'),
(10, 'quinn_seller', 4.6, '2023-10-01');

INSERT INTO BUYER VALUES
(1, 'jane_buyer', 4.9, '2023-01-20'),
(2, 'alice_buyer', 4.8, '2023-02-25'),
(3, 'diana_buyer', 4.7, '2023-03-15'),
(4, 'frank_buyer', 4.6, '2023-04-10'),
(5, 'henry_buyer', 4.9, '2023-05-20'),
(6, 'jack_buyer', 4.8, '2023-06-25'),
(7, 'leo_buyer', 4.7, '2023-07-30'),
(8, 'nick_buyer', 4.6, '2023-08-15'),
(9, 'paul_buyer', 4.9, '2023-09-10'),
(10, 'rose_buyer', 4.8, '2023-10-05');

INSERT INTO ITEM (item_id, name, item_condition, initial_price, description, quantity, start_time, end_time, seller_id) VALUES
(1, 'iPhone 14 Pro', 'New', 999.99, 'Brand new iPhone 14 Pro, 256GB', 1, '2024-01-01 09:00:00', '2024-01-10 21:00:00', 1),
(2, 'Gaming Laptop', 'New', 1299.99, 'RTX 4080, 32GB RAM', 1, '2024-01-05 10:00:00', '2024-01-15 20:00:00', 2),
(3, 'Vintage Watch', 'Refurbished', 499.99, 'Restored Rolex', 1, '2024-01-10 11:00:00', '2024-01-20 19:00:00', 3),
(4, 'Used Camera', 'Explained', 299.99, 'Canon DSLR, slight wear on body', 1, '2024-01-15 12:00:00', '2024-01-25 18:00:00', 4),
(5, 'Wireless Headphones', 'New', 149.99, 'Sony WH-1000XM5', 2, '2024-01-20 13:00:00', '2024-01-30 17:00:00', 5),
(6, 'Smart Watch', 'Refurbished', 199.99, 'Apple Watch Series 8', 1, '2024-01-25 14:00:00', '2024-02-04 16:00:00', 6),
(7, 'Tablet', 'New', 399.99, 'iPad Air', 1, '2024-02-01 09:00:00', '2024-02-10 21:00:00', 7),
(8, 'Desk Chair', 'Explained', 249.99, 'Minor scratch on left armrest', 1, '2024-02-05 10:00:00', '2024-02-15 20:00:00', 8),
(9, 'Monitor', 'New', 329.99, '4K 27-inch display', 3, '2024-02-10 11:00:00', '2024-02-20 19:00:00', 9),
(10, 'Keyboard', 'Refurbished', 89.99, 'Mechanical keyboard, cleaned', 2, '2024-02-15 12:00:00', '2024-02-25 18:00:00', 10),
(11, 'Mouse', 'New', 49.99, 'Logitech MX Master 3', 5, '2024-02-20 13:00:00', '2024-03-02 17:00:00', 1),
(12, 'Speakers', 'Explained', 159.99, 'One speaker has small dent', 1, '2024-02-25 14:00:00', '2024-03-06 16:00:00', 2),
(13, 'Coffee Maker', 'New', 79.99, 'Keurig K-Elite', 1, '2024-03-01 09:00:00', '2024-03-10 21:00:00', 3),
(14, 'Blender', 'Refurbished', 59.99, 'Ninja blender, like new', 1, '2024-03-05 10:00:00', '2024-03-15 20:00:00', 4),
(15, 'Vacuum Cleaner', 'New', 299.99, 'Dyson V15', 1, '2024-03-10 11:00:00', '2024-03-20 19:00:00', 5),
(16, 'Guitar', 'Explained', 399.99, 'Acoustic, needs new strings', 1, '2024-03-15 12:00:00', '2024-03-25 18:00:00', 6),
(17, 'Drone', 'New', 799.99, 'DJI Mini 3 Pro', 1, '2024-03-20 13:00:00', '2024-03-30 17:00:00', 7),
(18, 'Fitness Tracker', 'Refurbished', 69.99, 'Fitbit Charge 5', 2, '2024-03-25 14:00:00', '2024-04-04 16:00:00', 8),
(19, 'E-Reader', 'New', 119.99, 'Kindle Paperwhite', 1, '2024-04-01 09:00:00', '2024-04-10 21:00:00', 9),
(20, 'Power Bank', 'Explained', 29.99, 'Minor scuff on case', 4, '2024-04-05 10:00:00', '2024-04-15 20:00:00', 10),
(21, 'Webcam', 'New', 99.99, 'Logitech C920', 2, '2024-04-10 11:00:00', '2024-04-20 19:00:00', 1),
(22, 'Microphone', 'Refurbished', 129.99, 'Blue Yeti, works perfectly', 1, '2024-04-15 12:00:00', '2024-04-25 18:00:00', 2),
(23, 'External SSD', 'New', 149.99, '1TB Samsung T7', 3, '2024-04-20 13:00:00', '2024-04-30 17:00:00', 3),
(24, 'Backpack', 'Explained', 59.99, 'Zipper slightly stiff', 2, '2024-04-25 14:00:00', '2024-05-05 16:00:00', 4),
(25, 'Smartphone', 'New', 699.99, 'Samsung Galaxy S23', 1, '2024-05-01 09:00:00', '2024-05-10 21:00:00', 5);

INSERT INTO PICTURE VALUES
(1, '/images/iphone14_1.jpg', 1), 
(2, '/images/iphone14_2.jpg', 1),
(3, '/images/laptop_1.jpg', 2), 
(4, '/images/watch_1.jpg', 3),
(5, '/images/camera_1.jpg', 4), 
(6, '/images/headphones_1.jpg', 5),
(7, '/images/smartwatch_1.jpg', 6), 
(8, '/images/tablet_1.jpg', 7),
(9, '/images/chair_1.jpg', 8), 
(10, '/images/monitor_1.jpg', 9),
(11, '/images/keyboard_1.jpg', 10), 
(12, '/images/mouse_1.jpg', 11),
(13, '/images/speakers_1.jpg', 12), 
(14, '/images/coffee_1.jpg', 13),
(15, '/images/blender_1.jpg', 14), 
(16, '/images/vacuum_1.jpg', 15),
(17, '/images/guitar_1.jpg', 16), 
(18, '/images/drone_1.jpg', 17),
(19, '/images/fitness_1.jpg', 18), 
(20, '/images/ereader_1.jpg', 19),
(21, '/images/powerbank_1.jpg', 20), 
(22, '/images/webcam_1.jpg', 21),
(23, '/images/mic_1.jpg', 22), 
(24, '/images/ssd_1.jpg', 23),
(25, '/images/backpack_1.jpg', 24), 
(26, '/images/phone_1.jpg', 25),
(27, '/images/phone_2.jpg', 25);

INSERT INTO BID (bid_id, amount, bid_time, item_id, buyer_id) VALUES
-- Item 1 (iPhone) - ended
(1, 999.99, '2024-01-01 09:05:00', 1, 1),
(2, 1050.00, '2024-01-02 14:30:00', 1, 2),
(3, 1100.00, '2024-01-05 19:45:00', 1, 3),
(4, 1150.00, '2024-01-08 11:20:00', 1, 1),
(5, 1200.00, '2024-01-09 20:15:00', 1, 2),
(6, 1250.00, '2024-01-10 20:55:00', 1, 3),
-- Item 2 (Laptop) - ended
(7, 1299.99, '2024-01-05 10:10:00', 2, 4),
(8, 1350.00, '2024-01-08 15:00:00', 2, 5),
(9, 1400.00, '2024-01-12 12:30:00', 2, 6),
(10, 1450.00, '2024-01-14 18:45:00', 2, 4),
(11, 1500.00, '2024-01-15 19:55:00', 2, 5),
-- Item 3 (Watch) - ended
(12, 499.99, '2024-01-10 11:30:00', 3, 7),
(13, 550.00, '2024-01-14 09:15:00', 3, 8),
(14, 600.00, '2024-01-18 16:40:00', 3, 7),
(15, 650.00, '2024-01-19 18:50:00', 3, 9),
-- Item 4 (Camera) - ended (no bids!)
-- Item 5 (Headphones) - ended
(16, 149.99, '2024-01-20 13:15:00', 5, 10),
(17, 160.00, '2024-01-22 17:30:00', 5, 1),
(18, 175.00, '2024-01-28 14:45:00', 5, 2),
(19, 185.00, '2024-01-29 16:55:00', 5, 3),
-- Item 6 (Smart Watch) - ended
(20, 199.99, '2024-01-25 14:20:00', 6, 4),
(21, 210.00, '2024-01-28 10:00:00', 6, 5),
(22, 225.00, '2024-02-02 19:30:00', 6, 6),
-- Item 7 (Tablet) - still active
(23, 399.99, '2024-02-01 09:15:00', 7, 7),
(24, 420.00, '2024-02-03 13:45:00', 7, 8),
(25, 450.00, '2024-02-07 11:30:00', 7, 9),
-- Item 8 (Chair) - still active
(26, 249.99, '2024-02-05 10:20:00', 8, 10),
(27, 260.00, '2024-02-08 15:00:00', 8, 1),
-- Item 9 (Monitor) - ended
(28, 329.99, '2024-02-10 11:10:00', 9, 2),
(29, 350.00, '2024-02-14 12:30:00', 9, 3),
(30, 370.00, '2024-02-18 16:00:00', 9, 4),
(31, 390.00, '2024-02-19 18:55:00', 9, 5),
-- Item 10 (Keyboard) - ended
(32, 89.99, '2024-02-15 12:15:00', 10, 6),
(33, 95.00, '2024-02-18 14:30:00', 10, 7),
(34, 100.00, '2024-02-22 17:45:00', 10, 8),
-- Additional bids for other items
(35, 399.99, '2024-03-15 12:20:00', 16, 1),
(36, 420.00, '2024-03-18 15:30:00', 16, 2),
(37, 799.99, '2024-03-20 13:15:00', 17, 3),
(38, 850.00, '2024-03-25 16:45:00', 17, 4),
(39, 900.00, '2024-03-28 14:20:00', 17, 5),
(40, 699.99, '2024-05-01 09:10:00', 25, 6),
(41, 720.00, '2024-05-03 11:30:00', 25, 7),
(42, 750.00, '2024-05-05 14:45:00', 25, 8);

-- Update winners for ended auctions
UPDATE ITEM SET winner_buyer_id = 3, winning_bid_id = 6 WHERE item_id = 1;
UPDATE ITEM SET winner_buyer_id = 5, winning_bid_id = 11 WHERE item_id = 2;
UPDATE ITEM SET winner_buyer_id = 9, winning_bid_id = 15 WHERE item_id = 3;
UPDATE ITEM SET winner_buyer_id = NULL, winning_bid_id = NULL WHERE item_id = 4;  -- no bids
UPDATE ITEM SET winner_buyer_id = 3, winning_bid_id = 19 WHERE item_id = 5;
UPDATE ITEM SET winner_buyer_id = 6, winning_bid_id = 22 WHERE item_id = 6;
UPDATE ITEM SET winner_buyer_id = 5, winning_bid_id = 31 WHERE item_id = 9;
UPDATE ITEM SET winner_buyer_id = 8, winning_bid_id = 34 WHERE item_id = 10;
UPDATE ITEM SET winner_buyer_id = 2, winning_bid_id = 36 WHERE item_id = 16;
UPDATE ITEM SET winner_buyer_id = 5, winning_bid_id = 39 WHERE item_id = 17;

-- Mark winning bids
UPDATE BID SET is_winner = TRUE WHERE bid_id IN (6, 11, 15, 19, 22, 31, 34, 36, 39);

-- 3. SQL QUERIES FOR REQUIRED STATISTICS


-- 1: The most active seller (the one who has offered the most number of items)
SELECT s.seller_id, u.name, COUNT(i.item_id) AS items_offered
FROM SELLER s
JOIN USER_ACCOUNT u ON s.username = u.username
LEFT JOIN ITEM i ON s.seller_id = i.seller_id
GROUP BY s.seller_id, u.name
ORDER BY items_offered DESC
LIMIT 1;

-- 2: The most active buyer (the one who has bought the most number of items)
SELECT b.buyer_id, u.name, COUNT(i.item_id) AS items_bought
FROM BUYER b
JOIN USER_ACCOUNT u ON b.username = u.username
LEFT JOIN ITEM i ON b.buyer_id = i.winner_buyer_id
GROUP BY b.buyer_id, u.name
ORDER BY items_bought DESC
LIMIT 1;

-- 3: The most expensive item sold ever
SELECT i.item_id, i.name, i.description, b.amount AS sold_price
FROM ITEM i
JOIN BID b ON i.winning_bid_id = b.bid_id
WHERE i.end_time < NOW()
ORDER BY b.amount DESC
LIMIT 1;

-- 4: The most expensive item available (auction not expired, has bids)
SELECT i.item_id, i.name, i.description, i.initial_price, 
       MAX(b.amount) AS current_highest_bid
FROM ITEM i
LEFT JOIN BID b ON i.item_id = b.item_id
WHERE i.winner_buyer_id IS NULL   -- still available
GROUP BY i.item_id, i.name, i.description, i.initial_price
ORDER BY current_highest_bid DESC
LIMIT 1;

-- Most expensive item available by initial price (FIXED)
SELECT i.item_id, i.name, i.description, i.initial_price
FROM ITEM i
WHERE i.winner_buyer_id IS NULL   -- still available items
ORDER BY i.initial_price DESC
LIMIT 1;

-- 5: The cheapest item sold ever
SELECT i.item_id, i.name, i.description, b.amount AS sold_price
FROM ITEM i
JOIN BID b ON i.winning_bid_id = b.bid_id
WHERE i.end_time < NOW()
ORDER BY b.amount ASC
LIMIT 1;

-- The cheapest item available (FIXED)
SELECT i.item_id, i.name, i.description, i.initial_price
FROM ITEM i
WHERE i.winner_buyer_id IS NULL   -- still available items
ORDER BY i.initial_price ASC
LIMIT 1;

-- 7: All bids for a given item ordered by bid amount descending 
SELECT b.bid_id, b.amount, b.bid_time, u.name AS bidder_name, b.buyer_id
FROM BID b
JOIN BUYER bu ON b.buyer_id = bu.buyer_id
JOIN USER_ACCOUNT u ON bu.username = u.username
WHERE b.item_id = 1
ORDER BY b.amount DESC;

-- 8: All items listed by a particular seller 
SELECT i.item_id, i.name, i.initial_price, i.start_time, i.end_time, 
       CASE WHEN i.winner_buyer_id IS NOT NULL THEN 'Sold' ELSE 'Unsold' END AS status
FROM ITEM i
WHERE i.seller_id = 1
ORDER BY i.start_time DESC;

-- 9: All auctions won by a particular buyer 
SELECT i.item_id, i.name, b.amount AS winning_bid, i.end_time, s.seller_id, us.name AS seller_name
FROM ITEM i
JOIN BID b ON i.winning_bid_id = b.bid_id
JOIN SELLER s ON i.seller_id = s.seller_id
JOIN USER_ACCOUNT us ON s.username = us.username
WHERE i.winner_buyer_id = 3
ORDER BY i.end_time DESC;

-- 10: Items whose bidding period has expired but received no bids
SELECT i.item_id, i.name, i.description, i.initial_price, i.start_time, i.end_time, s.seller_id, u.name AS seller_name
FROM ITEM i
JOIN SELLER s ON i.seller_id = s.seller_id
JOIN USER_ACCOUNT u ON s.username = u.username
LEFT JOIN BID b ON i.item_id = b.item_id
WHERE i.end_time < NOW() AND b.bid_id IS NULL
GROUP BY i.item_id, i.name, i.description, i.initial_price, i.start_time, i.end_time, s.seller_id, u.name;

-- ADDITIONAL HELPER QUERIES (for verification)

SELECT item_id, name, initial_price, end_time 
FROM ITEM 
WHERE winner_buyer_id IS NULL
ORDER BY end_time;

-- View all ended auctions with winners
SELECT i.item_id, i.name, b.amount AS final_price, u.name AS winner_name
FROM ITEM i
JOIN BID b ON i.winning_bid_id = b.bid_id
JOIN BUYER bu ON b.buyer_id = bu.buyer_id
JOIN USER_ACCOUNT u ON bu.username = u.username
WHERE i.end_time < NOW() AND i.winner_buyer_id IS NOT NULL;

-- View seller activity summary
SELECT s.seller_id, u.name, COUNT(i.item_id) AS items_listed, 
       COUNT(CASE WHEN i.winner_buyer_id IS NOT NULL THEN 1 END) AS items_sold
FROM SELLER s
JOIN USER_ACCOUNT u ON s.username = u.username
LEFT JOIN ITEM i ON s.seller_id = i.seller_id
GROUP BY s.seller_id, u.name
ORDER BY items_listed DESC;

-- View buyer activity summary
SELECT b.buyer_id, u.name, COUNT(DISTINCT i.item_id) AS items_won, COUNT(bt.bid_id) AS total_bids_placed
FROM BUYER b
JOIN USER_ACCOUNT u ON b.username = u.username
LEFT JOIN ITEM i ON b.buyer_id = i.winner_buyer_id
LEFT JOIN BID bt ON b.buyer_id = bt.buyer_id
GROUP BY b.buyer_id, u.name
ORDER BY items_won DESC;
