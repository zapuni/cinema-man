-- Schema for cinema database following diagrams
CREATE DATABASE IF NOT EXISTS cinema2 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE cinema2;

DROP TABLE IF EXISTS tblTicket;
DROP TABLE IF EXISTS tblShowtimeSeatPrice;
DROP TABLE IF EXISTS tblSeat;
DROP TABLE IF EXISTS tblShowtime;
DROP TABLE IF EXISTS tblTheater;
DROP TABLE IF EXISTS tblBooking;
DROP TABLE IF EXISTS tblInvoice;
DROP TABLE IF EXISTS tblPayment;
DROP TABLE IF EXISTS tblMember;
DROP TABLE IF EXISTS tblLoyaltyCard;
DROP TABLE IF EXISTS tblCustomer;
DROP TABLE IF EXISTS tblStaff;
DROP TABLE IF EXISTS tblMovie;

CREATE TABLE tblStaff (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(40),
  username VARCHAR(100),
  password VARCHAR(255),
  dob DATE,
  email VARCHAR(40),
  phone VARCHAR(20)
);

CREATE TABLE tblCustomer (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(40),
  phone VARCHAR(20) UNIQUE,
  email VARCHAR(40),
  password VARCHAR(255)
);

CREATE TABLE tblLoyaltyCard (
  id INT PRIMARY KEY AUTO_INCREMENT,
  code VARCHAR(100) UNIQUE,
  points INT,
  tier VARCHAR(100),
  totalSpent DECIMAL(12,2) DEFAULT 0
);

CREATE TABLE tblMember (
  id INT PRIMARY KEY AUTO_INCREMENT,
  registerDate DATE,
  status VARCHAR(100),
  tblCustomerid INT,
  tblLoyaltyCardid INT,
  FOREIGN KEY (tblCustomerid) REFERENCES tblCustomer(id),
  FOREIGN KEY (tblLoyaltyCardid) REFERENCES tblLoyaltyCard(id)
);

CREATE TABLE tblPayment (
  id INT PRIMARY KEY AUTO_INCREMENT,
  amount DECIMAL(12,2),
  paymentMethod VARCHAR(100),
  transaction VARCHAR(100),
  paymentDate DATE,
  status VARCHAR(100)
);

CREATE TABLE tblInvoice (
  id INT PRIMARY KEY AUTO_INCREMENT,
  paymentDetails VARCHAR(255),
  issueDate DATE,
  totalAmount DECIMAL(12,2)
);

CREATE TABLE tblMovie (
  id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(255),
  genre VARCHAR(40),
  duration INT,
  rating VARCHAR(40),
  director VARCHAR(100),
  actors VARCHAR(255),
  releaseDate TIMESTAMP NULL,
  ageLimit VARCHAR(40),
  poster VARCHAR(255),
  status VARCHAR(40),
  description VARCHAR(255)
);

CREATE TABLE tblTheater (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(40),
  capacity INT,
  status VARCHAR(40),
  roomType VARCHAR(20)
);

CREATE TABLE tblSeat (
  id INT PRIMARY KEY AUTO_INCREMENT,
  `row` VARCHAR(20),
  number INT,
  type VARCHAR(40),
  tblTheaterid INT,
  FOREIGN KEY (tblTheaterid) REFERENCES tblTheater(id)
);

CREATE TABLE tblShowtime (
  id INT PRIMARY KEY AUTO_INCREMENT,
  showDate DATE,
  startTime TIMESTAMP,
  endTime TIMESTAMP,
  tblTheaterid INT,
  tblMovieid INT,
  FOREIGN KEY (tblTheaterid) REFERENCES tblTheater(id),
  FOREIGN KEY (tblMovieid) REFERENCES tblMovie(id)
);

CREATE TABLE tblShowtimeSeatPrice (
  status VARCHAR(20) DEFAULT 'available',
  price DECIMAL(12,2) DEFAULT 100000,
  currency VARCHAR(100) DEFAULT 'VND',
  effectiveFrom TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  lockedUntil TIMESTAMP NULL,
  tblSeatid INT,
  tblShowtimeid INT,
  FOREIGN KEY (tblSeatid) REFERENCES tblSeat(id),
  FOREIGN KEY (tblShowtimeid) REFERENCES tblShowtime(id),
  UNIQUE KEY uniq_st_seat (tblSeatid, tblShowtimeid)
);

CREATE TABLE tblBooking (
  id INT PRIMARY KEY AUTO_INCREMENT,
  bookingTime TIMESTAMP,
  status VARCHAR(20),
  discountApplied DECIMAL(12,2),
  totalAmount DECIMAL(12,2),
  tblStaffid INT NULL,          -- NULL for online booking
  tblCustomerid INT NULL,       -- NULL if guest booking
  tblInvoiceid INT NULL,        -- Created after booking
  tblPaymentid INT NULL,        -- Created during payment
  FOREIGN KEY (tblStaffid) REFERENCES tblStaff(id),
  FOREIGN KEY (tblCustomerid) REFERENCES tblCustomer(id),
  FOREIGN KEY (tblInvoiceid) REFERENCES tblInvoice(id),
  FOREIGN KEY (tblPaymentid) REFERENCES tblPayment(id)
);

CREATE TABLE tblTicket (
  id INT PRIMARY KEY AUTO_INCREMENT,
  price DECIMAL(12,2),
  tblBookingid INT NULL,
  tblSeatid INT,
  tblShowtimeid INT,
  FOREIGN KEY (tblSeatid) REFERENCES tblSeat(id),
  FOREIGN KEY (tblShowtimeid) REFERENCES tblShowtime(id)
);

-- Seed
INSERT INTO tblMovie(title, genre, duration, rating, director, actors, releaseDate, ageLimit, poster, status, description)
VALUES ('Super Hero','Action',120,'4.5','Director A','Actor X, Actor Y', NOW(), '13+', '/img/movies/super_hero.webp', 'Now Showing','Superman must reconcile his alien Kryptonian heritage with his human upbringing as reporter Clark Kent. As the embodiment of truth, justice and the human way he soon finds himself in a world that views these as old-fashioned.');
INSERT INTO tblMovie(title, genre, duration, rating, director, actors, releaseDate, ageLimit, poster, status, description)
VALUES ('RomCom 101','Romance',105,'4.2','Dir B','Actress Q, Actor W', NOW(), 'All', '/img/movies/romcom_101.jpg', 'Now Showing','Date night');
INSERT INTO tblMovie(title, genre, duration, rating, director, actors, releaseDate, ageLimit, poster, status, description)
VALUES ('Sci-Fi Epic','Sci-Fi',140,'4.3','Dir C','Actor E, Actress R', NOW(), '13+', '/img/movies/sci-fi_epic.jpg', 'Now Showing','Space adventure');
INSERT INTO tblMovie(title, genre, duration, rating, director, actors, releaseDate, ageLimit, poster, status, description)
VALUES ('Animated Fun','Animation',90,'4.1','Dir D','Voice Actor T, Voice Actress Y', NOW(), 'All', '/img/movies/animated_fun.jpg', 'Stop Showing','Family friendly');

INSERT INTO tblTheater(name, capacity, status, roomType) VALUES('Cinema 1', 100, 'active', '2D');

INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'A', seq, 'standard', 1 FROM (
  SELECT 1 as seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
) t;

INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'B', 1, 'standard', 1;
INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'B', seq, 'vip', 1 FROM (
  SELECT 2 as seq UNION SELECT 3 UNION SELECT 4
) t;
INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'B', 5, 'standard', 1;

INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'C', 1, 'standard', 1;
INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'C', seq, 'vip', 1 FROM (
  SELECT 2 as seq UNION SELECT 3 UNION SELECT 4
) t;
INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'C', 5, 'standard', 1;

INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'D', 1, 'standard', 1;
INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'D', seq, 'vip', 1 FROM (
  SELECT 2 as seq UNION SELECT 3 UNION SELECT 4
) t;
INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'D', 5, 'standard', 1;

INSERT INTO tblSeat(`row`, number, type, tblTheaterid)
SELECT 'E', seq, 'standard', 1 FROM (
  SELECT 1 as seq UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
) t;

INSERT INTO tblShowtime(showDate, startTime, endTime, tblTheaterid, tblMovieid) VALUES (CURDATE(), TIMESTAMP(CURDATE(), '06:00:00'), TIMESTAMP(CURDATE(), '09:00:00'), 1, 1);
INSERT INTO tblShowtime(showDate, startTime, endTime, tblTheaterid, tblMovieid) VALUES (CURDATE(), TIMESTAMP(CURDATE(), '09:00:00'), TIMESTAMP(CURDATE(), '12:00:00'), 1, 1);
INSERT INTO tblShowtime(showDate, startTime, endTime, tblTheaterid, tblMovieid) VALUES (CURDATE(), TIMESTAMP(CURDATE(), '12:00:00'), TIMESTAMP(CURDATE(), '15:00:00'), 1, 1);
INSERT INTO tblShowtime(showDate, startTime, endTime, tblTheaterid, tblMovieid) VALUES (CURDATE(), TIMESTAMP(CURDATE(), '15:00:00'), TIMESTAMP(CURDATE(), '18:00:00'), 1, 1);
INSERT INTO tblShowtime(showDate, startTime, endTime, tblTheaterid, tblMovieid) VALUES (CURDATE(), TIMESTAMP(CURDATE(), '18:00:00'), TIMESTAMP(CURDATE(), '21:00:00'), 1, 1);
INSERT INTO tblShowtime(showDate, startTime, endTime, tblTheaterid, tblMovieid) VALUES (DATE_ADD(CURDATE(), INTERVAL 1 DAY), TIMESTAMP(DATE_ADD(CURDATE(), INTERVAL 1 DAY), '12:00:00'), TIMESTAMP(DATE_ADD(CURDATE(), INTERVAL 1 DAY), '15:00:00'), 1, 2);
INSERT INTO tblShowtime(showDate, startTime, endTime, tblTheaterid, tblMovieid) VALUES (DATE_ADD(CURDATE(), INTERVAL 1 DAY), TIMESTAMP(DATE_ADD(CURDATE(), INTERVAL 1 DAY), '15:00:00'), TIMESTAMP(DATE_ADD(CURDATE(), INTERVAL 1 DAY), '18:00:00'), 1, 3);

-- Initialize showtime-seat availability as 'available' for each seat across all showtimes
INSERT INTO tblShowtimeSeatPrice (status, price, currency, effectiveFrom, tblSeatid, tblShowtimeid)
SELECT
    ELT(1 + FLOOR(RAND() * 3), 'available', 'selected', 'sold'),
    -- Kiểm tra loại ghế (sử dụng CASE để đặt giá)
    CASE
        WHEN s.type = 'vip' THEN 120000
        ELSE 100000
        END AS price,

    'VND',
    NOW(),
    s.id,
    st.id
FROM
    tblSeat s
        CROSS JOIN
    tblShowtime st
WHERE
    s.tblTheaterid = st.tblTheaterid;

-- Default staff for login
INSERT INTO tblStaff(name, username, password, dob, email, phone) VALUES ('Admin', 'admin', 'admin123', CURDATE(), 'admin@cinema.com', '0123456789');

-- Demo customer for login
INSERT INTO tblCustomer(name, phone, email, password) VALUES ('Giap', '0911614026', 'zap@cinema.com', '123456');
-- Loyalty cards demo with totalSpent for tier calculation
INSERT INTO tblLoyaltyCard(code, points, tier, totalSpent) VALUES
('CARD_MEM638238167', 100, 'Silver', 500000),
('CARD_MEM711941644', 200, 'Gold', 1500000),
('CARD_MEM540035570', 300, 'Platinum', 3500000),
('CARD_MEM766297913', 500, 'Diamond', 6000000),
('CARD_MEM756347829', 302, 'Platinum', 3700000);


