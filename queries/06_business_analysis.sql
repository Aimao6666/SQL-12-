-- B01 • Фильмдердің кассалық жиыны
SELECT m.title,count(t.ticket_id) AS tickets,sum(t.final_price) AS revenue
FROM movies m JOIN sessions s USING (movie_id) JOIN tickets t USING (session_id)
GROUP BY m.movie_id ORDER BY revenue DESC,m.title;

-- B02 • Әр залдың толуы
WITH capacity AS (SELECT hall_id,count(*) AS seats FROM seats GROUP BY hall_id),
shows AS (SELECT hall_id,count(*) AS shows FROM sessions GROUP BY hall_id),
sales AS (SELECT hall_id,count(*) AS sold FROM tickets GROUP BY hall_id)
SELECT c.cinema_name,h.hall_name,coalesce(sold,0) AS sold,seats*shows AS offered,
       round(100.0*coalesce(sold,0)/nullif(seats*shows,0),2) AS occupancy_pct
FROM halls h JOIN cinemas c USING (cinema_id) JOIN capacity USING (hall_id)
JOIN shows USING (hall_id) LEFT JOIN sales USING (hall_id) ORDER BY c.cinema_name,h.hall_name;

-- B03 • Ең танымал сеанс уақыты
SELECT s.starts_at::time AS slot,count(t.ticket_id) AS sold,
       count(DISTINCT s.session_id) AS shows
FROM sessions s LEFT JOIN tickets t USING (session_id)
GROUP BY slot ORDER BY sold DESC;

-- B04 • Орташа чек
WITH orders AS (SELECT booking_id,sum(amount) AS paid FROM payments GROUP BY booking_id)
SELECT count(*) AS orders,round(avg(paid),2) AS avg_check FROM orders;

-- B05 • Жеңілдіктің теңгедегі құны
SELECT sum(s.base_price-t.final_price) AS discount_kzt,
       sum(t.final_price) AS net_kzt FROM tickets t JOIN sessions s USING (session_id);

-- B06 • Төлем арналары
SELECT payment_method,count(*) AS payments,sum(amount) AS paid
FROM payments GROUP BY payment_method ORDER BY paid DESC,payment_method;

-- B07 • Қала бойынша түсім
SELECT c.city,count(DISTINCT c.cinema_id) AS branches,sum(t.final_price) AS revenue
FROM tickets t JOIN halls h USING (hall_id) JOIN cinemas c USING (cinema_id)
GROUP BY c.city ORDER BY revenue DESC,c.city;

-- B08 • Бір тапсырыстағы билет саны
WITH basket AS (SELECT b.booking_id,count(t.ticket_id) AS n FROM bookings b
LEFT JOIN tickets t USING (booking_id) WHERE b.status='confirmed' GROUP BY b.booking_id)
SELECT min(n) AS smallest,max(n) AS largest,round(avg(n),2) AS mean FROM basket;

-- B09 • Қайта тапсырыс бергендер
WITH buyers AS (SELECT customer_id,count(*) AS n FROM bookings
WHERE status='confirmed' GROUP BY customer_id)
SELECT count(*) AS buyers,count(*) FILTER (WHERE n>1) AS repeat_buyers FROM buyers;

-- B10 • Билет пен төлемді тексеру
WITH billed AS (SELECT booking_id,sum(final_price) AS bill FROM tickets GROUP BY booking_id),
paid AS (SELECT booking_id,sum(amount) AS receipt FROM payments GROUP BY booking_id)
SELECT count(*) AS orders_checked,count(*) FILTER (WHERE bill IS DISTINCT FROM receipt) AS discrepancies
FROM billed FULL OUTER JOIN paid USING (booking_id);
