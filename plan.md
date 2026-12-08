# План проекта (Вариант 1 — «Учебные новости»)

## Страницы
- `index.php` — 3 последние новости и статистика (всего записей, средняя длина заголовка, доля категории «Проекты»).
- `catalog.php` (+ `catalog.js`) — поиск `q`, фильтр `category`, сортировка `sort` (`new`, `old`, `title`), пагинация по 3 записи, счётчик карточек и скрытие описаний.
- `detail.php` — просмотр одной записи и добавление в избранное.
- `contacts.php` — вывод контактов из БД.
- `saved.php` — список избранного в `$_SESSION`.
- `api.php` — JSON из массива `data/info.php`.
- `api-app.php`, `api-app.js`, `api-news.php` — работа с новостями через `fetch`.
- `register.php`, `login.php`, `profile.php`, `logout.php` — регистрация, вход, профиль, выход.
- `admin.php` — добавление, редактирование и удаление для роли `admin`.

Общие `includes/header.php` и `includes/footer.php` вынесены из всех страниц. Переменная `$siteTitle = 'Учебные новости'` задана в `bootstrap.php`.

## Схема БД (`variant_01`)
- `news`: `id`, `title VARCHAR(120) NOT NULL`, `content TEXT NOT NULL`, `created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP`, `category VARCHAR(30) NOT NULL`.
- `contacts`: `id`, `name`, `email`, `address`, `working_hours`.
- `users`: `id`, `name`, `email` (`UNIQUE`), `password_hash`, `role` (`user` по умолчанию), `created_at`.

Для `category` выбран `VARCHAR(30)` с белым списком в PHP вместо `ENUM`, чтобы добавлять категории без `ALTER TABLE`.

## Три изменения интерфейса
1. Название сайта: «Пульс колледжа» → «Учебные новости» (`$siteTitle`) — сразу показывает тему сайта.
2. Подписи ссылок: «Открыть каталог» → «Смотреть все новости», «Подробнее» → «Читать далее» — понятнее для новых посетителей.
3. Представление даты: формат `ДД.ММ.ГГГГ` (`formatDate`) и столбцы «Категория» и «Дата» в таблице `admin.php` — быстрее читается хронология.

## Особенность варианта (пункт 4)
Функция `getProjectsStats()` в `data/info.php` перебирает массив циклом `foreach`, считает записи с `category === 'Проекты'` и вычисляет процент: `round(($projectsCount / $total) * 100, 1)`. При 12 записях (4 в «Проекты») доля равна `33.3%`.
