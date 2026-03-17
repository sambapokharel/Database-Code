-- ============================================
-- Cinema Ticket Booking System
-- INSERT Data Script
-- At least 5 rows for SETUP tables
-- At least 10 rows for TRANSACTION tables
-- ============================================

-- ==========================================
-- SETUP TABLES (5+ rows each)
-- ==========================================

-- THEATRE_3 (6 rows)
INSERT INTO THEATRE_3 VALUES (1, 'CineMax Multiplex', '01onal-555-0101');
INSERT INTO THEATRE_3 VALUES (2, 'StarLight Cinema', '01-555-0102');
INSERT INTO THEATRE_3 VALUES (3, 'Royal Pictures', '01-555-0103');
INSERT INTO THEATRE_3 VALUES (4, 'Galaxy Theatres', '01-555-0104');
INSERT INTO THEATRE_3 VALUES (5, 'Silver Screen Hall', '01-555-0105');
INSERT INTO THEATRE_3 VALUES (6, 'Grand Cinema Palace', '01-555-0106');

-- LOCATION_3 (6 rows)
INSERT INTO LOCATION_3 VALUES (1, 'London', 'England');
INSERT INTO LOCATION_3 VALUES (2, 'Manchester', 'England');
INSERT INTO LOCATION_3 VALUES (3, 'Birmingham', 'England');
INSERT INTO LOCATION_3 VALUES (4, 'Edinburgh', 'Scotland');
INSERT INTO LOCATION_3 VALUES (5, 'Cardiff', 'Wales');
INSERT INTO LOCATION_3 VALUES (6, 'Belfast', 'Northern Ireland');

-- HALL_3 (8 rows)
INSERT INTO HALL_3 VALUES (1, 1, 1, 'IMAX Hall', 1, 200);
INSERT INTO HALL_3 VALUES (2, 1, 1, 'Standard Hall', 2, 150);
INSERT INTO HALL_3 VALUES (3, 2, 2, 'Premium Hall', 1, 100);
INSERT INTO HALL_3 VALUES (4, 2, 2, 'VIP Lounge', 2, 50);
INSERT INTO HALL_3 VALUES (5, 3, 3, 'Screen 1', 1, 180);
INSERT INTO HALL_3 VALUES (6, 4, 4, 'Gold Class', 1, 80);
INSERT INTO HALL_3 VALUES (7, 5, 5, 'Main Hall', 1, 250);
INSERT INTO HALL_3 VALUES (8, 6, 6, 'Platinum Screen', 1, 120);

-- MOVIE_3 (8 rows)
INSERT INTO MOVIE_3 VALUES (1, 'The Dark Knight Returns', 165, 'English', 'Action', TO_DATE('2025-06-15', 'YYYY-MM-DD'));
INSERT INTO MOVIE_3 VALUES (2, 'Cosmic Odyssey', 142, 'English', 'Sci-Fi', TO_DATE('2025-07-01', 'YYYY-MM-DD'));
INSERT INTO MOVIE_3 VALUES (3, 'Love in Paris', 118, 'French', 'Romance', TO_DATE('2025-08-20', 'YYYY-MM-DD'));
INSERT INTO MOVIE_3 VALUES (4, 'Mystery Manor', 130, 'English', 'Thriller', TO_DATE('2025-09-10', 'YYYY-MM-DD'));
INSERT INTO MOVIE_3 VALUES (5, 'Animated Adventures', 95, 'English', 'Animation', TO_DATE('2025-10-05', 'YYYY-MM-DD'));
INSERT INTO MOVIE_3 VALUES (6, 'Bollywood Dreams', 155, 'Hindi', 'Drama', TO_DATE('2025-11-15', 'YYYY-MM-DD'));
INSERT INTO MOVIE_3 VALUES (7, 'Samurai Legacy', 140, 'Japanese', 'Action', TO_DATE('2025-12-01', 'YYYY-MM-DD'));
INSERT INTO MOVIE_3 VALUES (8, 'The Last Frontier', 150, 'English', 'Adventure', TO_DATE('2026-01-10', 'YYYY-MM-DD'));

-- TIME_SLOT_3 (5 rows)
INSERT INTO TIME_SLOT_3 VALUES (1, 'Morning Show', '09:00', '12:00');
INSERT INTO TIME_SLOT_3 VALUES (2, 'Matinee', '12:30', '15:30');
INSERT INTO TIME_SLOT_3 VALUES (3, 'Afternoon Show', '16:00', '19:00');
INSERT INTO TIME_SLOT_3 VALUES (4, 'Evening Show', '19:30', '22:30');
INSERT INTO TIME_SLOT_3 VALUES (5, 'Late Night', '23:00', '02:00');

-- ==========================================
-- TRANSACTION / CONFIGURATION TABLES (10+ rows each)
-- ==========================================

-- CUSTOMER_3 (12 rows)
INSERT INTO CUSTOMER_3 VALUES (1, 'John Smith', '123 Baker Street, London', 'john.smith@email.com', '07700-100001', TO_DATE('2025-01-15', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (2, 'Emma Johnson', '45 Oxford Road, Manchester', 'emma.j@email.com', '07700-100002', TO_DATE('2025-02-20', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (3, 'James Wilson', '78 High Street, Birmingham', 'james.w@email.com', '07700-100003', TO_DATE('2025-03-10', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (4, 'Sophie Brown', '12 Princess Street, Edinburgh', 'sophie.b@email.com', '07700-100004', TO_DATE('2025-04-05', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (5, 'Oliver Davis', '34 Queen Street, Cardiff', 'oliver.d@email.com', '07700-100005', TO_DATE('2025-05-18', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (6, 'Charlotte Taylor', '56 Royal Avenue, Belfast', 'charlotte.t@email.com', '07700-100006', TO_DATE('2025-06-22', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (7, 'William Anderson', '89 King Road, London', 'william.a@email.com', '07700-100007', TO_DATE('2025-07-30', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (8, 'Amelia Thomas', '23 Church Lane, Manchester', 'amelia.t@email.com', '07700-100008', TO_DATE('2025-08-14', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (9, 'Harry Martinez', '67 Park Road, Birmingham', 'harry.m@email.com', '07700-100009', TO_DATE('2025-09-01', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (10, 'Isla Robinson', '11 Mill Street, Edinburgh', 'isla.r@email.com', '07700-100010', TO_DATE('2025-10-11', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (11, 'George Clark', '44 Bridge Road, Cardiff', 'george.c@email.com', '07700-100011', TO_DATE('2025-11-05', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER_3 VALUES (12, 'Mia Lewis', '88 Station Road, Belfast', 'mia.l@email.com', '07700-100012', TO_DATE('2025-12-20', 'YYYY-MM-DD'));

-- SHOW_3 (15 rows)
INSERT INTO SHOW_3 VALUES (1, 1, 1, 4, TO_DATE('2025-10-01', 'YYYY-MM-DD'), 12.50, 'N');
INSERT INTO SHOW_3 VALUES (2, 2, 2, 3, TO_DATE('2025-10-01', 'YYYY-MM-DD'), 10.00, 'N');
INSERT INTO SHOW_3 VALUES (3, 3, 3, 2, TO_DATE('2025-10-02', 'YYYY-MM-DD'), 15.00, 'N');
INSERT INTO SHOW_3 VALUES (4, 4, 4, 4, TO_DATE('2025-10-03', 'YYYY-MM-DD'), 20.00, 'N');
INSERT INTO SHOW_3 VALUES (5, 5, 5, 1, TO_DATE('2025-10-04', 'YYYY-MM-DD'), 8.50, 'N');
INSERT INTO SHOW_3 VALUES (6, 1, 6, 4, TO_DATE('2025-10-05', 'YYYY-MM-DD'), 18.00, 'Y');
INSERT INTO SHOW_3 VALUES (7, 2, 7, 3, TO_DATE('2025-10-06', 'YYYY-MM-DD'), 9.50, 'N');
INSERT INTO SHOW_3 VALUES (8, 6, 8, 2, TO_DATE('2025-10-07', 'YYYY-MM-DD'), 11.00, 'N');
INSERT INTO SHOW_3 VALUES (9, 7, 1, 4, TO_DATE('2025-10-08', 'YYYY-MM-DD'), 14.00, 'N');
INSERT INTO SHOW_3 VALUES (10, 8, 2, 1, TO_DATE('2025-10-09', 'YYYY-MM-DD'), 10.50, 'N');
INSERT INTO SHOW_3 VALUES (11, 1, 3, 3, TO_DATE('2025-11-15', 'YYYY-MM-DD'), 13.00, 'N');
INSERT INTO SHOW_3 VALUES (12, 3, 5, 4, TO_DATE('2025-11-20', 'YYYY-MM-DD'), 16.00, 'Y');
INSERT INTO SHOW_3 VALUES (13, 4, 1, 2, TO_DATE('2025-12-25', 'YYYY-MM-DD'), 22.00, 'Y');
INSERT INTO SHOW_3 VALUES (14, 5, 7, 1, TO_DATE('2026-01-01', 'YYYY-MM-DD'), 9.00, 'Y');
INSERT INTO SHOW_3 VALUES (15, 8, 4, 4, TO_DATE('2026-02-14', 'YYYY-MM-DD'), 25.00, 'Y');

-- TICKET_3 (20 rows)
INSERT INTO TICKET_3 VALUES (1, 1, 1, 15, 'A', TO_DATE('2025-09-28', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (2, 1, 2, 22, 'B', TO_DATE('2025-09-29', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (3, 2, 3, 8, 'C', TO_DATE('2025-09-30', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (4, 3, 4, 3, 'A', TO_DATE('2025-10-01', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (5, 4, 5, 45, 'D', TO_DATE('2025-10-02', 'YYYY-MM-DD'), 'BOOKED');
INSERT INTO TICKET_3 VALUES (6, 5, 6, 12, 'B', TO_DATE('2025-10-03', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (7, 6, 7, 30, 'E', TO_DATE('2025-10-04', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (8, 7, 8, 5, 'A', TO_DATE('2025-10-05', 'YYYY-MM-DD'), 'CANCELLED');
INSERT INTO TICKET_3 VALUES (9, 8, 9, 18, 'C', TO_DATE('2025-10-06', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (10, 9, 10, 25, 'B', TO_DATE('2025-10-07', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (11, 10, 11, 7, 'A', TO_DATE('2025-11-14', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (12, 1, 11, 9, 'A', TO_DATE('2025-11-14', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (13, 2, 12, 14, 'B', TO_DATE('2025-11-18', 'YYYY-MM-DD'), 'BOOKED');
INSERT INTO TICKET_3 VALUES (14, 3, 13, 1, 'A', TO_DATE('2025-12-20', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (15, 11, 13, 2, 'A', TO_DATE('2025-12-22', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (16, 12, 14, 50, 'F', TO_DATE('2025-12-30', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (17, 4, 15, 10, 'B', TO_DATE('2026-02-10', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (18, 5, 15, 11, 'B', TO_DATE('2026-02-11', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (19, 6, 1, 20, 'C', TO_DATE('2025-09-29', 'YYYY-MM-DD'), 'PAID');
INSERT INTO TICKET_3 VALUES (20, 7, 3, 10, 'B', TO_DATE('2025-09-30', 'YYYY-MM-DD'), 'CANCELLED');

-- CANCEL_LOG_3 (5 rows)
INSERT INTO CANCEL_LOG_3 VALUES (1, 8, 'Customer Request', TO_DATE('2025-10-06', 'YYYY-MM-DD'), 'Change of plans');
INSERT INTO CANCEL_LOG_3 VALUES (2, 20, 'Customer Request', TO_DATE('2025-10-01', 'YYYY-MM-DD'), 'Booked wrong date');
INSERT INTO CANCEL_LOG_3 VALUES (3, 5, 'System Cancel', TO_DATE('2025-10-03', 'YYYY-MM-DD'), 'Payment timeout');
INSERT INTO CANCEL_LOG_3 VALUES (4, 13, 'Customer Request', TO_DATE('2025-11-19', 'YYYY-MM-DD'), 'Personal reasons');
INSERT INTO CANCEL_LOG_3 VALUES (5, 8, 'Refund Processed', TO_DATE('2025-10-08', 'YYYY-MM-DD'), 'Full refund issued');

COMMIT;
