-- Бос деректер қорында бір рет орындаңыз.
BEGIN;

CREATE TABLE cinemas (
    cinema_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cinema_name varchar(120) NOT NULL,
    city varchar(80) NOT NULL,
    address text NOT NULL
);

CREATE TABLE halls (
    hall_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cinema_id integer NOT NULL REFERENCES cinemas,
    hall_name varchar(80) NOT NULL,
    UNIQUE (cinema_id, hall_name)
);

CREATE TABLE seats (
    seat_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    hall_id integer NOT NULL REFERENCES halls,
    row_number integer NOT NULL CHECK (row_number > 0),
    seat_number integer NOT NULL CHECK (seat_number > 0),
    UNIQUE (hall_id, row_number, seat_number)
);

CREATE TABLE movies (
    movie_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title varchar(200) NOT NULL,
    duration_minutes integer NOT NULL CHECK (duration_minutes > 0),
    release_date date
);

CREATE TABLE genres (
    genre_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    genre_name varchar(80) NOT NULL UNIQUE
);

CREATE TABLE movie_genres (
    movie_id integer REFERENCES movies,
    genre_id integer REFERENCES genres,
    PRIMARY KEY (movie_id, genre_id)
);

CREATE TABLE sessions (
    session_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    movie_id integer NOT NULL REFERENCES movies,
    hall_id integer NOT NULL REFERENCES halls,
    starts_at timestamp NOT NULL,
    base_price numeric(10,2) NOT NULL CHECK (base_price >= 0),
    UNIQUE (hall_id, starts_at)
);

CREATE TABLE customers (
    customer_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name varchar(120) NOT NULL,
    email varchar(254) NOT NULL UNIQUE,
    phone varchar(30)
);

CREATE TABLE bookings (
    booking_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id integer NOT NULL REFERENCES customers,
    session_id integer NOT NULL REFERENCES sessions,
    booked_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status varchar(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','confirmed','cancelled'))
);

CREATE TABLE ticket_types (
    ticket_type_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    type_name varchar(80) NOT NULL UNIQUE
);

CREATE TABLE discounts (
    discount_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    discount_name varchar(100) NOT NULL UNIQUE,
    discount_percent numeric(5,2) NOT NULL CHECK (discount_percent BETWEEN 0 AND 100)
);

CREATE TABLE tickets (
    ticket_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    booking_id integer NOT NULL REFERENCES bookings,
    seat_id integer NOT NULL REFERENCES seats,
    ticket_type_id integer NOT NULL REFERENCES ticket_types,
    discount_id integer REFERENCES discounts,
    final_price numeric(10,2) NOT NULL CHECK (final_price >= 0),
    UNIQUE (booking_id, seat_id)
);

CREATE TABLE payments (
    payment_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    booking_id integer NOT NULL REFERENCES bookings,
    amount numeric(10,2) NOT NULL CHECK (amount > 0),
    payment_method varchar(30) NOT NULL,
    paid_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cinema_id integer NOT NULL REFERENCES cinemas,
    full_name varchar(120) NOT NULL,
    job_title varchar(80) NOT NULL
);

COMMIT;
