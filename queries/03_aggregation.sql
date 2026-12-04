-- Билет сатылымының жиынтығы
SELECT count(*) AS tickets_sold, sum(final_price) AS revenue_kzt,
       round(avg(final_price),2) AS mean_kzt, min(final_price), max(final_price) FROM tickets;

-- Кемінде 1000 билет өткен уақыттар
SELECT s.starts_at::time AS slot, count(*) AS tickets_sold
FROM tickets t JOIN sessions s USING (session_id)
WHERE s.starts_at >= DATE '2026-11-01'
GROUP BY slot HAVING count(*) >= 1000 ORDER BY tickets_sold DESC;

-- Түсімі екі миллионнан асқан төлем тәсілдері
SELECT payment_method, sum(amount) AS revenue_kzt FROM payments
WHERE amount > 0 GROUP BY payment_method HAVING sum(amount)>2000000 ORDER BY revenue_kzt DESC;

-- Күніне кемінде 200 тапсырыс
SELECT starts_at::date AS show_date, count(*) AS orders
FROM bookings JOIN sessions USING (session_id) WHERE status='confirmed'
GROUP BY show_date HAVING count(*)>=200 ORDER BY show_date;

-- Орташа бағасы 1500 теңгеден жоғары билет түрлері
SELECT type_name, round(avg(final_price),2) AS mean_price
FROM tickets JOIN ticket_types USING (ticket_type_id) WHERE final_price>0
GROUP BY type_name HAVING avg(final_price)>1500 ORDER BY mean_price DESC;

-- Кемінде екі филиалы бар қалалар
SELECT city, count(*) AS branches FROM cinemas WHERE city <> ''
GROUP BY city HAVING count(*)>=2 ORDER BY city;
