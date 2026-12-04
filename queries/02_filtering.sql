-- Екі қаладағы кинотеатрлар
SELECT cinema_name, city FROM cinemas WHERE city IN ('Алматы','Астана') ORDER BY city, cinema_name;

-- Ұзақтығы 90–105 минут
SELECT title, duration_minutes FROM movies WHERE duration_minutes BETWEEN 90 AND 105 ORDER BY duration_minutes, title;

-- К әрпінен басталатын атаулар
SELECT title FROM movies WHERE title LIKE 'К%' ORDER BY title;

-- Наурыздан бері шыққан ұзақ фильмдер
SELECT title, release_date, duration_minutes FROM movies
WHERE release_date >= DATE '2026-03-01' AND duration_minutes > 100 ORDER BY release_date;

-- Екі ірі қаладан тыс филиалдар
SELECT cinema_name, city FROM cinemas WHERE NOT (city='Алматы' OR city='Астана') ORDER BY city, cinema_name;
