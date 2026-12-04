-- Кинотеатрлар тізімі
SELECT cinema_id, cinema_name, city FROM cinemas ORDER BY city, cinema_name;

-- Желі қамтыған қалалар
SELECT DISTINCT city FROM cinemas ORDER BY city;

-- Ең ұзақ бес фильм
SELECT title, duration_minutes FROM movies ORDER BY duration_minutes DESC, movie_id LIMIT 5;
