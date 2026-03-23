-- =====================================================
-- Movie Ticket Booking System - Sample Data
-- =====================================================
USE movie_booking_db;

-- =====================================================
-- ADMINS (password: admin123 - hashed with SHA-256 + salt)
-- =====================================================
INSERT INTO admins (full_name, email, password_hash, password_salt, role) VALUES
('Super Admin', 'superadmin@moviebook.com', 'a9f51566bd6705f7ea6ad54bb9deb449f795582d6529a0e22207b8981233ec58', 'salt123', 'SUPER_ADMIN'),
('Admin User', 'admin@moviebook.com', 'a9f51566bd6705f7ea6ad54bb9deb449f795582d6529a0e22207b8981233ec58', 'salt123', 'ADMIN');

-- =====================================================
-- USERS (password: user123 - hashed with SHA-256 + salt)
-- =====================================================
INSERT INTO users (full_name, email, phone, password_hash, password_salt, is_verified) VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'b4b811fa77391754caedce2f86a195e1e55cb1b1c8600079ceb3afdaad281d35', 'salt456', TRUE),
('Priya Patel', 'priya@gmail.com', '9876543211', 'b4b811fa77391754caedce2f86a195e1e55cb1b1c8600079ceb3afdaad281d35', 'salt456', TRUE),
('Amit Kumar', 'amit@gmail.com', '9876543212', 'b4b811fa77391754caedce2f86a195e1e55cb1b1c8600079ceb3afdaad281d35', 'salt456', TRUE),
('Sneha Gupta', 'sneha@gmail.com', '9876543213', 'b4b811fa77391754caedce2f86a195e1e55cb1b1c8600079ceb3afdaad281d35', 'salt456', TRUE),
('Vikram Singh', 'vikram@gmail.com', '9876543214', 'b4b811fa77391754caedce2f86a195e1e55cb1b1c8600079ceb3afdaad281d35', 'salt456', TRUE);

-- =====================================================
-- CATEGORIES
-- =====================================================
INSERT INTO categories (name, description, icon) VALUES
('Action', 'High-octane action movies', '💥'),
('Comedy', 'Laugh-out-loud comedies', '😂'),
('Drama', 'Emotional and gripping dramas', '🎭'),
('Horror', 'Spine-chilling horror films', '👻'),
('Romance', 'Love stories and romantic films', '❤️'),
('Sci-Fi', 'Science fiction adventures', '🚀'),
('Thriller', 'Edge-of-your-seat thrillers', '🔪'),
('Animation', 'Animated movies for all ages', '🎨');

-- =====================================================
-- MOVIES
-- =====================================================
INSERT INTO movies (title, description, genre, language, duration_minutes, release_date, poster_url, banner_url, trailer_url, cast_info, director, rating, total_ratings, category_id, price_multiplier, is_trending) VALUES
('The Dark Knight Returns', 'Batman faces his greatest challenge yet as Gotham descends into chaos. A thrilling sequel that pushes the boundaries of superhero storytelling.', 'Action,Thriller', 'English', 165, '2026-03-15', 'https://picsum.photos/seed/movie1/300/450', 'https://picsum.photos/seed/banner1/1200/500', '#', 'Christian Bale, Heath Ledger, Aaron Eckhart', 'Christopher Nolan', 4.8, 1250, 1, 1.20, TRUE),
('Hera Pheri 4', 'Raju, Shyam and Baburao are back with another hilarious adventure that will leave you in splits.', 'Comedy', 'Hindi', 145, '2026-03-10', 'https://picsum.photos/seed/movie2/300/450', 'https://picsum.photos/seed/banner2/1200/500', '#', 'Akshay Kumar, Suniel Shetty, Paresh Rawal', 'Priyadarshan', 4.5, 980, 2, 1.00, TRUE),
('Interstellar 2', 'A new crew ventures into the unknown reaches of space, discovering wonders and dangers beyond imagination.', 'Sci-Fi,Drama', 'English', 180, '2026-02-28', 'https://picsum.photos/seed/movie3/300/450', 'https://picsum.photos/seed/banner3/1200/500', '#', 'Matthew McConaughey, Anne Hathaway', 'Christopher Nolan', 4.7, 2100, 6, 1.30, TRUE),
('The Conjuring: Last Rites', 'Ed and Lorraine Warren face their most terrifying case yet in this final chapter of the franchise.', 'Horror,Thriller', 'English', 130, '2026-03-20', 'https://picsum.photos/seed/movie4/300/450', 'https://picsum.photos/seed/banner4/1200/500', '#', 'Patrick Wilson, Vera Farmiga', 'James Wan', 4.3, 870, 4, 1.10, TRUE),
('Dil Se Phir', 'A heartwarming love story set across the vibrant landscapes of India, celebrating love in its purest form.', 'Romance,Drama', 'Hindi', 155, '2026-03-05', 'https://picsum.photos/seed/movie5/300/450', 'https://picsum.photos/seed/banner5/1200/500', '#', 'Ranbir Kapoor, Deepika Padukone', 'Imtiaz Ali', 4.2, 650, 5, 1.00, FALSE),
('Avengers: New Era', 'A new generation of heroes rises to protect Earth from an unprecedented cosmic threat.', 'Action,Sci-Fi', 'English', 175, '2026-04-01', 'https://picsum.photos/seed/movie6/300/450', 'https://picsum.photos/seed/banner6/1200/500', '#', 'Tom Holland, Zendaya, Oscar Isaac', 'Russo Brothers', 4.6, 3200, 1, 1.50, TRUE),
('KGF Chapter 3', 'Rocky Bhai returns for the epic conclusion of the KGF saga, with bigger action and higher stakes.', 'Action,Drama', 'Kannada', 170, '2026-03-18', 'https://picsum.photos/seed/movie7/300/450', 'https://picsum.photos/seed/banner7/1200/500', '#', 'Yash, Srinidhi Shetty', 'Prashanth Neel', 4.9, 4500, 1, 1.40, TRUE),
('Murder Mystery 3', 'Detective couple Nick and Audrey stumble upon yet another murder mystery during their vacation.', 'Comedy,Thriller', 'English', 110, '2026-02-14', 'https://picsum.photos/seed/movie8/300/450', 'https://picsum.photos/seed/banner8/1200/500', '#', 'Adam Sandler, Jennifer Aniston', 'Kyle Newacheck', 3.8, 520, 2, 1.00, FALSE),
('Toy Story 5', 'Woody, Buzz, and the gang embark on a brand new adventure that celebrates the magic of childhood.', 'Animation,Comedy', 'English', 105, '2026-03-25', 'https://picsum.photos/seed/movie9/300/450', 'https://picsum.photos/seed/banner9/1200/500', '#', 'Tom Hanks, Tim Allen', 'Pete Docter', 4.4, 1800, 8, 1.10, TRUE),
('Pushpa 3: The Rampage', 'Pushpa Raj faces new enemies and old allies in the most explosive chapter of his story.', 'Action,Drama', 'Telugu', 168, '2026-04-10', 'https://picsum.photos/seed/movie10/300/450', 'https://picsum.photos/seed/banner10/1200/500', '#', 'Allu Arjun, Rashmika Mandanna', 'Sukumar', 4.7, 5200, 1, 1.50, TRUE);

-- =====================================================
-- THEATRES
-- =====================================================
INSERT INTO theatres (name, location, city, total_seats) VALUES
('PVR Cinemas - Select City', 'Saket District Centre, Press Enclave Marg', 'Delhi', 120),
('INOX Megaplex', 'R City Mall, LBS Marg, Ghatkopar', 'Mumbai', 150),
('Cinepolis - Forum Mall', 'Forum Value Mall, Whitefield', 'Bangalore', 100);

-- =====================================================
-- SHOWS (next 7 days)
-- =====================================================
INSERT INTO shows (movie_id, theatre_id, show_date, show_time, base_price, available_seats) VALUES
-- The Dark Knight Returns
(1, 1, CURDATE(), '10:00:00', 250.00, 120),
(1, 1, CURDATE(), '14:00:00', 300.00, 120),
(1, 1, CURDATE(), '18:00:00', 350.00, 120),
(1, 2, CURDATE(), '11:00:00', 280.00, 150),
(1, 3, CURDATE(), '16:00:00', 270.00, 100),
-- Hera Pheri 4
(2, 1, CURDATE(), '10:30:00', 200.00, 120),
(2, 2, CURDATE(), '13:00:00', 220.00, 150),
(2, 2, CURDATE(), '19:00:00', 280.00, 150),
-- Interstellar 2
(3, 1, CURDATE() + INTERVAL 1 DAY, '11:00:00', 300.00, 120),
(3, 2, CURDATE() + INTERVAL 1 DAY, '15:00:00', 320.00, 150),
(3, 3, CURDATE(), '20:00:00', 350.00, 100),
-- The Conjuring
(4, 1, CURDATE(), '21:00:00', 280.00, 120),
(4, 3, CURDATE() + INTERVAL 1 DAY, '22:00:00', 300.00, 100),
-- Avengers
(6, 1, CURDATE() + INTERVAL 2 DAY, '10:00:00', 400.00, 120),
(6, 2, CURDATE() + INTERVAL 2 DAY, '14:00:00', 450.00, 150),
(6, 3, CURDATE() + INTERVAL 2 DAY, '18:00:00', 420.00, 100),
-- KGF 3
(7, 1, CURDATE(), '12:00:00', 350.00, 120),
(7, 2, CURDATE(), '16:00:00', 380.00, 150),
-- Toy Story 5
(9, 1, CURDATE() + INTERVAL 3 DAY, '10:00:00', 200.00, 120),
(9, 3, CURDATE() + INTERVAL 3 DAY, '14:00:00', 220.00, 100),
-- Pushpa 3
(10, 1, CURDATE() + INTERVAL 5 DAY, '12:00:00', 380.00, 120),
(10, 2, CURDATE() + INTERVAL 5 DAY, '16:00:00', 400.00, 150),
(10, 3, CURDATE() + INTERVAL 5 DAY, '20:00:00', 420.00, 100);

-- =====================================================
-- SEATS (Generate for first few shows)
-- Rows A-J, 12 seats per row = 120 seats per show
-- =====================================================
DELIMITER //
CREATE PROCEDURE generate_seats()
BEGIN
    DECLARE s_id INT;
    DECLARE r CHAR(1);
    DECLARE n INT;
    DECLARE s_price DECIMAL(10,2);
    DECLARE base DECIMAL(10,2);
    DECLARE done INT DEFAULT FALSE;
    DECLARE show_cursor CURSOR FOR SELECT show_id, base_price FROM shows;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN show_cursor;
    read_loop: LOOP
        FETCH show_cursor INTO s_id, base;
        IF done THEN LEAVE read_loop; END IF;

        SET r = 'A';
        WHILE r <= 'J' DO
            SET n = 1;
            WHILE n <= 12 DO
                IF r IN ('A', 'B') THEN
                    SET s_price = base * 1.5; -- VIP
                    INSERT INTO seats (show_id, seat_row, seat_number, seat_type, price, is_booked)
                    VALUES (s_id, r, n, 'VIP', s_price, FALSE);
                ELSEIF r IN ('C', 'D', 'E') THEN
                    SET s_price = base * 1.2; -- PREMIUM
                    INSERT INTO seats (show_id, seat_row, seat_number, seat_type, price, is_booked)
                    VALUES (s_id, r, n, 'PREMIUM', s_price, FALSE);
                ELSE
                    SET s_price = base; -- REGULAR
                    INSERT INTO seats (show_id, seat_row, seat_number, seat_type, price, is_booked)
                    VALUES (s_id, r, n, 'REGULAR', s_price, FALSE);
                END IF;
                SET n = n + 1;
            END WHILE;
            SET r = CHAR(ASCII(r) + 1);
        END WHILE;
    END LOOP;
    CLOSE show_cursor;
END //
DELIMITER ;

CALL generate_seats();
DROP PROCEDURE IF EXISTS generate_seats;

-- Mark some seats as booked for realism
UPDATE seats SET is_booked = TRUE WHERE show_id = 1 AND seat_row = 'A' AND seat_number IN (3, 4, 5);
UPDATE seats SET is_booked = TRUE WHERE show_id = 1 AND seat_row = 'C' AND seat_number IN (6, 7);
UPDATE seats SET is_booked = TRUE WHERE show_id = 2 AND seat_row = 'B' AND seat_number IN (1, 2, 8, 9);

-- =====================================================
-- COUPONS
-- =====================================================
INSERT INTO coupons (code, description, discount_percent, discount_amount, min_order_amount, max_discount, usage_limit, expiry_date) VALUES
('WELCOME50', 'Welcome offer - 50% off on first booking', 50.00, 0, 200.00, 500.00, 1000, '2026-12-31 23:59:59'),
('FLAT100', 'Flat ₹100 off on all bookings', 0, 100.00, 300.00, 100.00, 500, '2026-06-30 23:59:59'),
('MOVIEMANIA', '30% off on weekend shows', 30.00, 0, 250.00, 300.00, 200, '2026-09-30 23:59:59'),
('SUPER20', '20% off on premium seats', 20.00, 0, 500.00, 400.00, 300, '2026-08-31 23:59:59'),
('FIRSTSHOW', 'Flat ₹150 off on morning shows', 0, 150.00, 200.00, 150.00, 100, '2026-05-31 23:59:59');

-- =====================================================
-- SAMPLE BOOKINGS
-- =====================================================
INSERT INTO bookings (booking_code, user_id, show_id, total_seats, subtotal, discount, total_amount, coupon_id, status) VALUES
('BK20260301001', 1, 1, 3, 1125.00, 500.00, 625.00, 1, 'CONFIRMED'),
('BK20260301002', 2, 2, 2, 600.00, 100.00, 500.00, 2, 'CONFIRMED'),
('BK20260301003', 3, 5, 4, 1080.00, 0, 1080.00, NULL, 'CONFIRMED'),
('BK20260301004', 1, 3, 2, 700.00, 0, 700.00, NULL, 'COMPLETED');

-- =====================================================
-- BOOKING SEATS
-- =====================================================
INSERT INTO booking_seats (booking_id, seat_id) VALUES
(1, 3), (1, 4), (1, 5),     -- Booking 1: Show 1, Row A seats 3,4,5
(2, 133), (2, 134);          -- Booking 2: Show 2

-- =====================================================
-- PAYMENTS
-- =====================================================
INSERT INTO payments (booking_id, amount, payment_method, card_last_four, transaction_id, status) VALUES
(1, 625.00, 'CREDIT_CARD', '4242', 'TXN20260301001', 'SUCCESS'),
(2, 500.00, 'UPI', NULL, 'TXN20260301002', 'SUCCESS'),
(3, 1080.00, 'DEBIT_CARD', '8910', 'TXN20260301003', 'SUCCESS'),
(4, 700.00, 'NET_BANKING', NULL, 'TXN20260301004', 'SUCCESS');

-- =====================================================
-- REVIEWS
-- =====================================================
INSERT INTO reviews (user_id, movie_id, rating, comment) VALUES
(1, 1, 5, 'Absolutely stunning! The best Batman movie ever made. Christopher Nolan is a genius!'),
(2, 1, 4, 'Great movie with amazing performances. A must-watch for superhero fans.'),
(3, 2, 5, 'Hera Pheri is back and funnier than ever! Paresh Rawal steals the show.'),
(1, 3, 5, 'Mind-blowing! The visuals and story are out of this world.'),
(4, 7, 5, 'KGF 3 exceeded all expectations. Yash is phenomenal as Rocky Bhai!'),
(2, 7, 4, 'Great action sequences but the story could have been tighter.'),
(5, 9, 4, 'Nostalgic and heartwarming. Toy Story never disappoints!'),
(3, 6, 5, 'The Avengers have never been better. An absolute spectacle!'),
(1, 10, 5, 'Pushpa 3 is pure mass entertainment. Allu Arjun is on fire!'),
(4, 4, 3, 'Scary but predictable. Expected more from the franchise.');

-- =====================================================
-- WISHLIST
-- =====================================================
INSERT INTO wishlist (user_id, movie_id) VALUES
(1, 6), (1, 10),
(2, 3), (2, 9),
(3, 1), (3, 7);

-- =====================================================
-- NOTIFICATIONS
-- =====================================================
INSERT INTO notifications (user_id, title, message, type) VALUES
(1, 'Booking Confirmed!', 'Your booking BK20260301001 for The Dark Knight Returns has been confirmed.', 'BOOKING'),
(1, 'Exclusive Offer!', 'Use code WELCOME50 to get 50% off on your next booking!', 'OFFER'),
(2, 'Booking Confirmed!', 'Your booking BK20260301002 for Hera Pheri 4 has been confirmed.', 'BOOKING'),
(3, 'New Release Alert!', 'Avengers: New Era is releasing soon. Book your tickets now!', 'SYSTEM'),
(1, 'Booking Complete', 'Your booking BK20260301004 for Interstellar 2 has been completed. Rate the movie!', 'BOOKING');

-- =====================================================
-- RECENTLY VIEWED
-- =====================================================
INSERT INTO recently_viewed (user_id, movie_id) VALUES
(1, 1), (1, 3), (1, 6), (1, 10),
(2, 1), (2, 7), (2, 9),
(3, 2), (3, 6);
