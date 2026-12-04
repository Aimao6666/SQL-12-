-- Жаңа, бос базаға арналған тест деректері.
BEGIN;

INSERT INTO cinemas (cinema_name, city, address) VALUES
    ('Алатау', 'Алматы', 'Абай даңғылы, 10'),
    ('Самал', 'Алматы', 'Достық даңғылы, 24'),
    ('Арман', 'Астана', 'Тұран даңғылы, 15'),
    ('Жұлдыз', 'Астана', 'Сарыарқа даңғылы, 32'),
    ('Шұғыла', 'Шымкент', 'Тәуке хан даңғылы, 18'),
    ('Тұлпар', 'Қарағанды', 'Бұқар жырау даңғылы, 40'),
    ('Ертіс', 'Павлодар', 'Астана көшесі, 12'),
    ('Ақжайық', 'Орал', 'Достық даңғылы, 27'),
    ('Сырдария', 'Қызылорда', 'Абай даңғылы, 16'),
    ('Каспий', 'Ақтау', '12-шағынаудан, 8');

INSERT INTO halls (cinema_id, hall_name)
SELECT cinema_id, n || '-зал' FROM cinemas CROSS JOIN generate_series(1,2) AS n ORDER BY cinema_id,n;
INSERT INTO seats (hall_id,row_number,seat_number)
SELECT hall_id,r,s FROM halls CROSS JOIN generate_series(1,5) AS r
CROSS JOIN generate_series(1,8) AS s ORDER BY hall_id,r,s;

INSERT INTO movies (title, duration_minutes, release_date) VALUES
    ('Соңғы пойыз', 105, '2026-01-15'),
    ('Қаладағы демалыс', 92, '2026-02-05'),
    ('Дала құпиясы', 118, '2026-02-19'),
    ('Жұлдыздарға сапар', 112, '2026-03-12'),
    ('Кішкентай батыр', 84, '2026-03-26'),
    ('Түнгі қоңырау', 101, '2026-04-09'),
    ('Көне қамал', 124, '2026-04-23'),
    ('Бір шаңырақ астында', 98, '2026-05-07'),
    ('Көктемгі кездесу', 96, '2026-05-21'),
    ('Жоғалған карта', 108, '2026-06-04');

INSERT INTO genres (genre_name) VALUES
    ('Драма'),
    ('Комедия'),
    ('Шытырман оқиға'),
    ('Фантастика'),
    ('Анимация'),
    ('Триллер'),
    ('Детектив'),
    ('Тарихи'),
    ('Отбасылық'),
    ('Романтика');

INSERT INTO movie_genres (movie_id, genre_id) VALUES
    (1, 1),
    (1, 6),
    (2, 2),
    (2, 9),
    (3, 7),
    (3, 3),
    (4, 4),
    (4, 3),
    (5, 5),
    (5, 9),
    (6, 6),
    (6, 7),
    (7, 8),
    (7, 1),
    (8, 9),
    (8, 1),
    (9, 10),
    (9, 2),
    (10, 3),
    (10, 2);

INSERT INTO ticket_types (type_name) VALUES
    ('Ересек'),
    ('Студент'),
    ('Бала'),
    ('Зейнеткер');

INSERT INTO discounts (discount_name, discount_percent) VALUES
    ('Студенттік жеңілдік', 20),
    ('Балаларға жеңілдік', 40),
    ('Зейнеткерлік жеңілдік', 30);

INSERT INTO customers (full_name, email, phone) VALUES
    ('Аружан Ахмет', 'customer1@example.com', '+77000000001'),
    ('Әли Ахмет', 'customer2@example.com', '+77000000002'),
    ('Айдана Ахмет', 'customer3@example.com', '+77000000003'),
    ('Данияр Ахмет', 'customer4@example.com', '+77000000004'),
    ('Мадина Ахмет', 'customer5@example.com', '+77000000005'),
    ('Арман Ахмет', 'customer6@example.com', '+77000000006'),
    ('Әсел Ахмет', 'customer7@example.com', '+77000000007'),
    ('Ерасыл Ахмет', 'customer8@example.com', '+77000000008'),
    ('Алина Ахмет', 'customer9@example.com', '+77000000009'),
    ('Нұрлан Ахмет', 'customer10@example.com', '+77000000010'),
    ('Аружан Омар', 'customer11@example.com', '+77000000011'),
    ('Әли Омар', 'customer12@example.com', '+77000000012'),
    ('Айдана Омар', 'customer13@example.com', '+77000000013'),
    ('Данияр Омар', 'customer14@example.com', '+77000000014'),
    ('Мадина Омар', 'customer15@example.com', '+77000000015'),
    ('Арман Омар', 'customer16@example.com', '+77000000016'),
    ('Әсел Омар', 'customer17@example.com', '+77000000017'),
    ('Ерасыл Омар', 'customer18@example.com', '+77000000018'),
    ('Алина Омар', 'customer19@example.com', '+77000000019'),
    ('Нұрлан Омар', 'customer20@example.com', '+77000000020'),
    ('Аружан Серік', 'customer21@example.com', '+77000000021'),
    ('Әли Серік', 'customer22@example.com', '+77000000022'),
    ('Айдана Серік', 'customer23@example.com', '+77000000023'),
    ('Данияр Серік', 'customer24@example.com', '+77000000024'),
    ('Мадина Серік', 'customer25@example.com', '+77000000025'),
    ('Арман Серік', 'customer26@example.com', '+77000000026'),
    ('Әсел Серік', 'customer27@example.com', '+77000000027'),
    ('Ерасыл Серік', 'customer28@example.com', '+77000000028'),
    ('Алина Серік', 'customer29@example.com', '+77000000029'),
    ('Нұрлан Серік', 'customer30@example.com', '+77000000030'),
    ('Аружан Әлім', 'customer31@example.com', '+77000000031'),
    ('Әли Әлім', 'customer32@example.com', '+77000000032'),
    ('Айдана Әлім', 'customer33@example.com', '+77000000033'),
    ('Данияр Әлім', 'customer34@example.com', '+77000000034'),
    ('Мадина Әлім', 'customer35@example.com', '+77000000035'),
    ('Арман Әлім', 'customer36@example.com', '+77000000036'),
    ('Әсел Әлім', 'customer37@example.com', '+77000000037'),
    ('Ерасыл Әлім', 'customer38@example.com', '+77000000038'),
    ('Алина Әлім', 'customer39@example.com', '+77000000039'),
    ('Нұрлан Әлім', 'customer40@example.com', '+77000000040'),
    ('Аружан Болат', 'customer41@example.com', '+77000000041'),
    ('Әли Болат', 'customer42@example.com', '+77000000042'),
    ('Айдана Болат', 'customer43@example.com', '+77000000043'),
    ('Данияр Болат', 'customer44@example.com', '+77000000044'),
    ('Мадина Болат', 'customer45@example.com', '+77000000045'),
    ('Арман Болат', 'customer46@example.com', '+77000000046'),
    ('Әсел Болат', 'customer47@example.com', '+77000000047'),
    ('Ерасыл Болат', 'customer48@example.com', '+77000000048'),
    ('Алина Болат', 'customer49@example.com', '+77000000049'),
    ('Нұрлан Болат', 'customer50@example.com', '+77000000050'),
    ('Аружан Мұрат', 'customer51@example.com', '+77000000051'),
    ('Әли Мұрат', 'customer52@example.com', '+77000000052'),
    ('Айдана Мұрат', 'customer53@example.com', '+77000000053'),
    ('Данияр Мұрат', 'customer54@example.com', '+77000000054'),
    ('Мадина Мұрат', 'customer55@example.com', '+77000000055'),
    ('Арман Мұрат', 'customer56@example.com', '+77000000056'),
    ('Әсел Мұрат', 'customer57@example.com', '+77000000057'),
    ('Ерасыл Мұрат', 'customer58@example.com', '+77000000058'),
    ('Алина Мұрат', 'customer59@example.com', '+77000000059'),
    ('Нұрлан Мұрат', 'customer60@example.com', '+77000000060'),
    ('Аружан Сапар', 'customer61@example.com', '+77000000061'),
    ('Әли Сапар', 'customer62@example.com', '+77000000062'),
    ('Айдана Сапар', 'customer63@example.com', '+77000000063'),
    ('Данияр Сапар', 'customer64@example.com', '+77000000064'),
    ('Мадина Сапар', 'customer65@example.com', '+77000000065'),
    ('Арман Сапар', 'customer66@example.com', '+77000000066'),
    ('Әсел Сапар', 'customer67@example.com', '+77000000067'),
    ('Ерасыл Сапар', 'customer68@example.com', '+77000000068'),
    ('Алина Сапар', 'customer69@example.com', '+77000000069'),
    ('Нұрлан Сапар', 'customer70@example.com', '+77000000070'),
    ('Аружан Төлеген', 'customer71@example.com', '+77000000071'),
    ('Әли Төлеген', 'customer72@example.com', '+77000000072'),
    ('Айдана Төлеген', 'customer73@example.com', '+77000000073'),
    ('Данияр Төлеген', 'customer74@example.com', '+77000000074'),
    ('Мадина Төлеген', 'customer75@example.com', '+77000000075'),
    ('Арман Төлеген', 'customer76@example.com', '+77000000076'),
    ('Әсел Төлеген', 'customer77@example.com', '+77000000077'),
    ('Ерасыл Төлеген', 'customer78@example.com', '+77000000078'),
    ('Алина Төлеген', 'customer79@example.com', '+77000000079'),
    ('Нұрлан Төлеген', 'customer80@example.com', '+77000000080'),
    ('Аружан Қасым', 'customer81@example.com', '+77000000081'),
    ('Әли Қасым', 'customer82@example.com', '+77000000082'),
    ('Айдана Қасым', 'customer83@example.com', '+77000000083'),
    ('Данияр Қасым', 'customer84@example.com', '+77000000084'),
    ('Мадина Қасым', 'customer85@example.com', '+77000000085'),
    ('Арман Қасым', 'customer86@example.com', '+77000000086'),
    ('Әсел Қасым', 'customer87@example.com', '+77000000087'),
    ('Ерасыл Қасым', 'customer88@example.com', '+77000000088'),
    ('Алина Қасым', 'customer89@example.com', '+77000000089'),
    ('Нұрлан Қасым', 'customer90@example.com', '+77000000090'),
    ('Аружан Жұмабек', 'customer91@example.com', '+77000000091'),
    ('Әли Жұмабек', 'customer92@example.com', '+77000000092'),
    ('Айдана Жұмабек', 'customer93@example.com', '+77000000093'),
    ('Данияр Жұмабек', 'customer94@example.com', '+77000000094'),
    ('Мадина Жұмабек', 'customer95@example.com', '+77000000095'),
    ('Арман Жұмабек', 'customer96@example.com', '+77000000096'),
    ('Әсел Жұмабек', 'customer97@example.com', '+77000000097'),
    ('Ерасыл Жұмабек', 'customer98@example.com', '+77000000098'),
    ('Алина Жұмабек', 'customer99@example.com', '+77000000099'),
    ('Нұрлан Жұмабек', 'customer100@example.com', '+77000000100'),
    ('Аружан Ермек', 'customer101@example.com', '+77000000101'),
    ('Әли Ермек', 'customer102@example.com', '+77000000102'),
    ('Айдана Ермек', 'customer103@example.com', '+77000000103'),
    ('Данияр Ермек', 'customer104@example.com', '+77000000104'),
    ('Мадина Ермек', 'customer105@example.com', '+77000000105'),
    ('Арман Ермек', 'customer106@example.com', '+77000000106'),
    ('Әсел Ермек', 'customer107@example.com', '+77000000107'),
    ('Ерасыл Ермек', 'customer108@example.com', '+77000000108'),
    ('Алина Ермек', 'customer109@example.com', '+77000000109'),
    ('Нұрлан Ермек', 'customer110@example.com', '+77000000110'),
    ('Аружан Бекен', 'customer111@example.com', '+77000000111'),
    ('Әли Бекен', 'customer112@example.com', '+77000000112'),
    ('Айдана Бекен', 'customer113@example.com', '+77000000113'),
    ('Данияр Бекен', 'customer114@example.com', '+77000000114'),
    ('Мадина Бекен', 'customer115@example.com', '+77000000115'),
    ('Арман Бекен', 'customer116@example.com', '+77000000116'),
    ('Әсел Бекен', 'customer117@example.com', '+77000000117'),
    ('Ерасыл Бекен', 'customer118@example.com', '+77000000118'),
    ('Алина Бекен', 'customer119@example.com', '+77000000119'),
    ('Нұрлан Бекен', 'customer120@example.com', '+77000000120'),
    ('Аружан Рахым', 'customer121@example.com', '+77000000121'),
    ('Әли Рахым', 'customer122@example.com', '+77000000122'),
    ('Айдана Рахым', 'customer123@example.com', '+77000000123'),
    ('Данияр Рахым', 'customer124@example.com', '+77000000124'),
    ('Мадина Рахым', 'customer125@example.com', '+77000000125'),
    ('Арман Рахым', 'customer126@example.com', '+77000000126'),
    ('Әсел Рахым', 'customer127@example.com', '+77000000127'),
    ('Ерасыл Рахым', 'customer128@example.com', '+77000000128'),
    ('Алина Рахым', 'customer129@example.com', '+77000000129'),
    ('Нұрлан Рахым', 'customer130@example.com', '+77000000130'),
    ('Аружан Қанат', 'customer131@example.com', '+77000000131'),
    ('Әли Қанат', 'customer132@example.com', '+77000000132'),
    ('Айдана Қанат', 'customer133@example.com', '+77000000133'),
    ('Данияр Қанат', 'customer134@example.com', '+77000000134'),
    ('Мадина Қанат', 'customer135@example.com', '+77000000135'),
    ('Арман Қанат', 'customer136@example.com', '+77000000136'),
    ('Әсел Қанат', 'customer137@example.com', '+77000000137'),
    ('Ерасыл Қанат', 'customer138@example.com', '+77000000138'),
    ('Алина Қанат', 'customer139@example.com', '+77000000139'),
    ('Нұрлан Қанат', 'customer140@example.com', '+77000000140'),
    ('Аружан Аман', 'customer141@example.com', '+77000000141'),
    ('Әли Аман', 'customer142@example.com', '+77000000142'),
    ('Айдана Аман', 'customer143@example.com', '+77000000143'),
    ('Данияр Аман', 'customer144@example.com', '+77000000144'),
    ('Мадина Аман', 'customer145@example.com', '+77000000145'),
    ('Арман Аман', 'customer146@example.com', '+77000000146'),
    ('Әсел Аман', 'customer147@example.com', '+77000000147'),
    ('Ерасыл Аман', 'customer148@example.com', '+77000000148'),
    ('Алина Аман', 'customer149@example.com', '+77000000149'),
    ('Нұрлан Аман', 'customer150@example.com', '+77000000150');

INSERT INTO employees (cinema_id, full_name, job_title)
SELECT cinema_id, e.full_name, e.job_title FROM cinemas
CROSS JOIN (VALUES ('Айгүл Әли','Әкімші'),('Ержан Серік','Кассир'),
                   ('Меруерт Әлім','Кассир'),('Асқар Болат','Киномеханик')) AS e(full_name,job_title);

-- 14 күн, үш уақыт аралығы. Бастапқы кестелер бос болуы керек.
INSERT INTO sessions (movie_id,hall_id,starts_at,base_price)
SELECT 1 + (h.hall_id - 1 + day_no + slot) % 10, h.hall_id,
       (DATE '2026-11-01' + day_no) + start_time, price
FROM halls h CROSS JOIN generate_series(0,13) AS day_no
CROSS JOIN (VALUES (0,TIME '12:00',1500),(1,TIME '16:00',2000),
                   (2,TIME '20:00',2500)) AS times(slot,start_time,price)
ORDER BY day_no, h.hall_id, slot;

INSERT INTO bookings (customer_id,session_id,booked_at,status)
SELECT 1 + (s.session_id * 7 + n) % 150, s.session_id,
       s.starts_at - n * INTERVAL '30 minutes', 'confirmed'
FROM sessions s CROSS JOIN LATERAL generate_series(1,
    CASE s.starts_at::time WHEN TIME '12:00' THEN 2 WHEN TIME '16:00' THEN 4 ELSE 6 END) AS n
ORDER BY s.session_id, n;

WITH numbered AS (
    SELECT b.*, row_number() OVER (PARTITION BY session_id ORDER BY booking_id) AS pos
    FROM bookings b
), auditorium_seats AS (
    SELECT seat_id,hall_id,row_number() OVER (PARTITION BY hall_id ORDER BY row_number,seat_number) AS pos
    FROM seats
)
INSERT INTO tickets (booking_id,session_id,hall_id,seat_id,ticket_type_id,discount_id,final_price)
SELECT b.booking_id,s.session_id,s.hall_id,a.seat_id,1 + (b.booking_id + k) % 4,
       d.discount_id,round(s.base_price * (1 - coalesce(d.discount_percent,0)/100),2)
FROM numbered b JOIN sessions s USING (session_id)
CROSS JOIN generate_series(1,2) k
JOIN auditorium_seats a ON a.hall_id=s.hall_id AND a.pos=(b.pos-1)*2+k
LEFT JOIN discounts d ON d.discount_id=(b.booking_id+k)%4
ORDER BY b.booking_id,k;

INSERT INTO payments (booking_id,amount,payment_method,paid_at)
SELECT b.booking_id,sum(t.final_price),
       CASE b.booking_id % 3 WHEN 0 THEN 'card' WHEN 1 THEN 'cash' ELSE 'mobile' END,
       b.booked_at + INTERVAL '2 minutes'
FROM bookings b JOIN tickets t USING (booking_id)
GROUP BY b.booking_id ORDER BY b.booking_id;
COMMIT;
