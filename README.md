# Учебные новости (Вариант 1)

Проект по заданиям варианта 1 (пункты 2–20) на базе заготовки `01-college-news`.

## Запуск

1. Откройте папку `C:\OpenServer\domains\variant-01` в PyCharm (или в Open Server).
2. Запустите Open Server (Apache 2.4 + PHP 8.0 с `pdo_mysql`, `mbstring` и MySQL 5.7).
3. Импортируйте `variant_01.sql` в MySQL — создастся база `variant_01` с таблицами `news`, `contacts`, `users`, 12 новостями, 2 контактами и 2 тестовыми аккаунтами.
4. При необходимости скопируйте `config.example.php` в `config.php` и укажите свой логин/пароль БД.
5. Откройте `http://variant-01:8081/index.php`.

## Тестовые аккаунты

- `user`: `student@college.test` / `StudentPass2026!`
- `admin`: `editor@college.test` / `EditorPass2026!`
