-- Баға санаттары
SELECT CASE WHEN final_price<1500 THEN 'Арзан' WHEN final_price<2200 THEN 'Орташа'
       ELSE 'Жоғары' END AS price_band,count(*) FROM tickets GROUP BY price_band ORDER BY price_band;

-- Сеанс уақыттары
SELECT CASE WHEN extract(hour FROM starts_at)<15 THEN 'Түс'
       WHEN extract(hour FROM starts_at)<19 THEN 'Түстен кейін' ELSE 'Кеш' END AS period,
       count(*) FROM sessions GROUP BY period ORDER BY period;

-- Бронь күйі
SELECT CASE status WHEN 'confirmed' THEN 'Расталды' WHEN 'pending' THEN 'Күтуде'
       ELSE 'Бас тартылды' END AS state,count(*) FROM bookings GROUP BY state;

-- Клиенттің белсенділігі
WITH n AS (SELECT c.customer_id,count(b.booking_id) AS orders
    FROM customers c LEFT JOIN bookings b USING (customer_id) GROUP BY c.customer_id)
SELECT CASE WHEN orders>=23 THEN 'Жиі' WHEN orders>0 THEN 'Белсенді' ELSE 'Жаңа' END AS segment,
       count(*) FROM n GROUP BY segment ORDER BY segment;

-- Осы демонстрацияны BEGIN-нен COMMIT-ке дейін бірге орындаңыз.
BEGIN;
CREATE TEMP TABLE demo_bookings AS
SELECT booking_id,status FROM bookings ORDER BY booking_id LIMIT 3;
ALTER TABLE demo_bookings ADD COLUMN note text;
ALTER TABLE demo_bookings ALTER COLUMN note SET DEFAULT 'Тексерілді';
UPDATE demo_bookings SET status='pending' WHERE booking_id=(SELECT min(booking_id) FROM demo_bookings);
UPDATE demo_bookings SET note='Байланысу қажет' WHERE status='pending';
DELETE FROM demo_bookings WHERE booking_id=(SELECT max(booking_id) FROM demo_bookings);
SELECT * FROM demo_bookings ORDER BY booking_id;
DROP TABLE demo_bookings;
COMMIT;
