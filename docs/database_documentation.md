# Деректер қорының сөздігі

## Жобалау шешімдері
Анықтамалықтар жеке сақталады. Мысалы, фильмнің жанры өзгерсе, билет немесе сеанс жазбасын түзету қажет емес. Фильм мен жанр арасындағы M:N қатынасы movie_genres арқылы екі 1:N қатынасқа бөлінеді.
Билеттегі session_id және hall_id әдейі қайталанады: құрамды сыртқы кілттер тапсырыстың сеансын және орынның залын тексереді. UNIQUE(session_id, seat_id) бір орынды сол сеансқа екі рет сатуға жол бермейді. Нақты сатылған баға final_price өрісінде бекітіледі.
Залдың толуы = сатылған билет / (залдағы орын саны × өткізілген сеанс саны). Бос орындары бар сеанстар да бөлімге кіреді. Кестедегі уақыт — кинотеатрдың жергілікті уақыты. Қайтарымдар бұл оқу моделіне кірмейді.


**cinemas** — Кинотеатрдың атауы, қаласы және мекенжайы. PK: cinema_id.

- cinema_name varchar(120) NOT NULL
- city varchar(80) NOT NULL
- address text NOT NULL

**halls** — Филиалға тиесілі зал. PK: hall_id.

- cinema_id integer NOT NULL REFERENCES cinemas
- hall_name varchar(80) NOT NULL

**seats** — Залдағы қатар және орын. PK: seat_id.

- hall_id integer NOT NULL REFERENCES halls
- row_number integer NOT NULL CHECK (row_number > 0)
- seat_number integer NOT NULL CHECK (seat_number > 0)

**movies** — Фильм атауы, ұзақтығы және шыққан күні. PK: movie_id.

- title varchar(200) NOT NULL
- duration_minutes integer NOT NULL CHECK (duration_minutes > 0)
- release_date date

**genres** — Фильм жанры. PK: genre_id.

- genre_name varchar(80) NOT NULL UNIQUE

**sessions** — Фильм көрсетілімі, уақыты мен базалық бағасы. PK: session_id.

- movie_id integer NOT NULL REFERENCES movies
- hall_id integer NOT NULL REFERENCES halls
- starts_at timestamp NOT NULL
- base_price numeric(10,2) NOT NULL CHECK (base_price >= 0)

**customers** — Клиенттің аты-жөні және байланыс деректері. PK: customer_id.

- full_name varchar(120) NOT NULL
- email varchar(254) NOT NULL UNIQUE
- phone varchar(30)

**bookings** — Клиенттің бір сеансқа жасаған тапсырысы. PK: booking_id.

- customer_id integer NOT NULL REFERENCES customers
- session_id integer NOT NULL REFERENCES sessions
- booked_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
- status varchar(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending','confirmed','cancelled'))

**ticket_types** — Билеттің тарифтік санаты. PK: ticket_type_id.

- type_name varchar(80) NOT NULL UNIQUE

**discounts** — Жеңілдік атауы мен пайызы. PK: discount_id.

- discount_name varchar(100) NOT NULL UNIQUE
- discount_percent numeric(5,2) NOT NULL CHECK (discount_percent BETWEEN 0 AND 100)

**tickets** — Белгілі бір сеанс пен орынға берілген билет. PK: ticket_id.

- booking_id integer NOT NULL REFERENCES bookings
- seat_id integer NOT NULL REFERENCES seats
- ticket_type_id integer NOT NULL REFERENCES ticket_types
- discount_id integer REFERENCES discounts
- final_price numeric(10,2) NOT NULL CHECK (final_price >= 0)
- session_id integer NOT NULL
- hall_id integer NOT NULL

**payments** — Тапсырыс үшін түскен төлем. PK: payment_id.

- booking_id integer NOT NULL REFERENCES bookings
- amount numeric(10,2) NOT NULL CHECK (amount > 0)
- payment_method varchar(30) NOT NULL
- paid_at timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP

**employees** — Филиал қызметкері мен лауазымы. PK: employee_id.

- cinema_id integer NOT NULL REFERENCES cinemas
- full_name varchar(120) NOT NULL
- job_title varchar(80) NOT NULL

**movie_genres** — Фильм мен жанрдың көпке-көп байланысы. PK: movie_id + genre_id.

- movie_id integer REFERENCES movies
- genre_id integer REFERENCES genres
