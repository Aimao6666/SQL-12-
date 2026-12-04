-- INNER JOIN • Алғашқы күннің кестесі
SELECT c.cinema_name,h.hall_name,m.title,s.starts_at
FROM sessions s JOIN movies m USING (movie_id) JOIN halls h USING (hall_id)
JOIN cinemas c USING (cinema_id) WHERE s.starts_at::date=DATE '2026-11-01'
ORDER BY s.starts_at,c.cinema_name,h.hall_name;

-- LEFT JOIN • Сатып алмаған клиент те есепке кіреді
SELECT c.customer_id,c.full_name,count(b.booking_id) AS bookings
FROM customers c LEFT JOIN bookings b USING (customer_id)
GROUP BY c.customer_id ORDER BY bookings DESC,c.customer_id;

-- RIGHT JOIN • Барлық жанрлар
SELECT g.genre_name,count(mg.movie_id) AS films
FROM movie_genres mg RIGHT JOIN genres g USING (genre_id)
GROUP BY g.genre_id ORDER BY films DESC,g.genre_name;

-- FULL OUTER JOIN • Билет сомасы мен төлемді салыстыру
WITH sales AS (
    SELECT booking_id,sum(final_price) AS billed FROM tickets GROUP BY booking_id
), receipts AS (
    SELECT booking_id,sum(amount) AS paid FROM payments GROUP BY booking_id
)
SELECT booking_id,billed,paid FROM sales FULL OUTER JOIN receipts USING (booking_id)
WHERE billed IS DISTINCT FROM paid ORDER BY booking_id;

-- Бірінші тапсырыстың билет деректері
SELECT b.booking_id,c.full_name,m.title,s.starts_at,se.row_number,se.seat_number,t.final_price
FROM tickets t JOIN bookings b USING (booking_id) JOIN customers c USING (customer_id)
JOIN sessions s ON s.session_id=t.session_id JOIN movies m USING (movie_id)
JOIN seats se USING (seat_id) WHERE b.booking_id=1 ORDER BY se.seat_number;

-- Фильм жанрлары
SELECT m.title,g.genre_name FROM movies m JOIN movie_genres mg USING (movie_id)
JOIN genres g USING (genre_id) ORDER BY m.title,g.genre_name;

-- Қызметкерлердің филиалдары
SELECT c.cinema_name,e.full_name,e.job_title FROM employees e
JOIN cinemas c USING (cinema_id) ORDER BY c.cinema_name,e.employee_id;

-- Жеңілдігі бар және жоқ билеттер
SELECT coalesce(d.discount_name,'Жеңілдіксіз') AS offer,count(*) AS tickets
FROM tickets t LEFT JOIN discounts d USING (discount_id)
GROUP BY d.discount_name ORDER BY offer;
