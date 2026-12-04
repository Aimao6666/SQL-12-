-- 01 файлының артынан, дерек енгізер алдында орындаңыз.
BEGIN;
ALTER TABLE bookings ADD UNIQUE (booking_id, session_id);
ALTER TABLE sessions ADD UNIQUE (session_id, hall_id);
ALTER TABLE seats ADD UNIQUE (seat_id, hall_id);
ALTER TABLE tickets
    ADD COLUMN session_id integer NOT NULL,
    ADD COLUMN hall_id integer NOT NULL,
    ADD FOREIGN KEY (booking_id, session_id) REFERENCES bookings (booking_id, session_id),
    ADD FOREIGN KEY (session_id, hall_id) REFERENCES sessions (session_id, hall_id),
    ADD FOREIGN KEY (seat_id, hall_id) REFERENCES seats (seat_id, hall_id),
    ADD UNIQUE (session_id, seat_id);
COMMIT;
