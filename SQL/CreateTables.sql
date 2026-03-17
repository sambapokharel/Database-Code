-- ============================================
-- Cinema Ticket Booking System
-- DDL Script - CREATE TABLE Statements
-- 3NF Normalized Tables
-- ============================================

-- THEATRE_3: Stores theater information
CREATE TABLE THEATRE_3 (
    theatre_id    NUMBER PRIMARY KEY,
    theatre_name  VARCHAR2(100) NOT NULL,
    theatre_phone VARCHAR2(20)
);

-- LOCATION_3: Stores location (city/state) information
CREATE TABLE LOCATION_3 (
    location_id NUMBER PRIMARY KEY,
    city_name   VARCHAR2(100) NOT NULL,
    state_name  VARCHAR2(100) NOT NULL
);

-- HALL_3: Stores hall details within a theatre at a location
CREATE TABLE HALL_3 (
    hall_id       NUMBER PRIMARY KEY,
    theatre_id    NUMBER NOT NULL,
    location_id   NUMBER NOT NULL,
    hall_name     VARCHAR2(100),
    hall_number   NUMBER NOT NULL,
    hall_capacity NUMBER NOT NULL,
    CONSTRAINT fk_hall_theatre FOREIGN KEY (theatre_id) REFERENCES THEATRE_3(theatre_id),
    CONSTRAINT fk_hall_location FOREIGN KEY (location_id) REFERENCES LOCATION_3(location_id)
);

-- MOVIE_3: Stores movie information
CREATE TABLE MOVIE_3 (
    movie_id       NUMBER PRIMARY KEY,
    movie_title    VARCHAR2(200) NOT NULL,
    movie_duration NUMBER,
    language_name  VARCHAR2(50),
    genre_name     VARCHAR2(50),
    release_date   DATE
);

-- TIME_SLOT_3: Stores show time slot definitions
CREATE TABLE TIME_SLOT_3 (
    time_slot_id NUMBER PRIMARY KEY,
    time_label   VARCHAR2(50) NOT NULL,
    start_time   VARCHAR2(10) NOT NULL,
    end_time     VARCHAR2(10) NOT NULL
);

-- SHOW_3: Stores show schedule details
CREATE TABLE SHOW_3 (
    show_id      NUMBER PRIMARY KEY,
    movie_id     NUMBER NOT NULL,
    hall_id      NUMBER NOT NULL,
    time_slot_id NUMBER NOT NULL,
    show_date    DATE NOT NULL,
    ticket_price NUMBER(10,2) NOT NULL,
    holiday_flag CHAR(1) DEFAULT 'N',
    CONSTRAINT fk_show_movie FOREIGN KEY (movie_id) REFERENCES MOVIE_3(movie_id),
    CONSTRAINT fk_show_hall FOREIGN KEY (hall_id) REFERENCES HALL_3(hall_id),
    CONSTRAINT fk_show_timeslot FOREIGN KEY (time_slot_id) REFERENCES TIME_SLOT_3(time_slot_id)
);

-- CUSTOMER_3: Stores customer (user) details
CREATE TABLE CUSTOMER_3 (
    customer_id        NUMBER PRIMARY KEY,
    customer_name      VARCHAR2(100) NOT NULL,
    customer_address   VARCHAR2(200),
    customer_email     VARCHAR2(100),
    customer_phone     VARCHAR2(20),
    customer_join_date DATE DEFAULT SYSDATE
);

-- TICKET_3: Stores ticket/booking transactions
CREATE TABLE TICKET_3 (
    ticket_id      NUMBER PRIMARY KEY,
    customer_id    NUMBER NOT NULL,
    show_id        NUMBER NOT NULL,
    seat_number    NUMBER NOT NULL,
    seat_row       VARCHAR2(5) NOT NULL,
    booking_date   DATE DEFAULT SYSDATE,
    payment_status VARCHAR2(20) DEFAULT 'BOOKED',
    CONSTRAINT fk_ticket_customer FOREIGN KEY (customer_id) REFERENCES CUSTOMER_3(customer_id),
    CONSTRAINT fk_ticket_show FOREIGN KEY (show_id) REFERENCES SHOW_3(show_id),
    CONSTRAINT chk_payment_status CHECK (payment_status IN ('BOOKED', 'PAID', 'CANCELLED'))
);

-- CANCEL_LOG_3: Stores cancellation records
CREATE TABLE CANCEL_LOG_3 (
    cancellation_id     NUMBER PRIMARY KEY,
    ticket_id           NUMBER NOT NULL,
    cancellation_type   VARCHAR2(50),
    cancellation_date   DATE DEFAULT SYSDATE,
    cancellation_reason VARCHAR2(200),
    CONSTRAINT fk_cancel_ticket FOREIGN KEY (ticket_id) REFERENCES TICKET_3(ticket_id)
);

-- ============================================
-- SEQUENCES for auto-generating IDs
-- ============================================
CREATE SEQUENCE seq_theatre_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_location_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_hall_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_movie_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_timeslot_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_show_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_customer_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_ticket_id START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE seq_cancel_id START WITH 1 INCREMENT BY 1;
