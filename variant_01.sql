SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS variant_01
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE variant_01;

CREATE TABLE IF NOT EXISTS news (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(120) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    category VARCHAR(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS contacts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    email VARCHAR(191) NOT NULL,
    address VARCHAR(255) NOT NULL,
    working_hours VARCHAR(120) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    email VARCHAR(191) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY users_email_unique (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO news (id, title, content, created_at, category) VALUES
(1, 'Расписание консультаций на октябрь', 'Консультации по PHP и базам данных проходят по вторникам в 204 кабинете.', '2026-10-02 10:00:00', 'Учёба'),
(2, 'Разбор заданий по проекту базы данных', 'На паре проверим схемы таблиц, типы столбцов и связи перед сдачей работы.', '2026-10-05 11:00:00', 'Учёба'),
(3, 'Проверка вывода <b>Тест</b> в шаблонах', 'Учебный пример: теги <b>Тест</b> и <i>код</i> должны выводиться обычным текстом.', '2026-10-08 12:00:00', 'Учёба'),
(4, 'Собрание перед производственной практикой', 'В среду в актовом зале выдадут направления и расскажут про оформление дневника.', '2026-10-12 09:30:00', 'Практика'),
(5, 'Стажировка в компании "Вектор"', 'Открыт набор на осеннюю практику по поддержке серверов и настройке рабочих мест.', '2026-10-15 10:00:00', 'Практика'),
(6, 'Приём отчётов по учебной практике', 'Студенты третьих курсов сдают подписанные характеристики в методический кабинет.', '2026-10-15 10:00:00', 'Практика'),
(7, 'Конкурс работ «Мой первый сайт»', 'Заявки от студенческих команд принимаются до конца месяца через кураторов групп.', '2026-10-20 14:00:00', 'Проекты'),
(8, 'Командный проект расписания звонков', 'Вторая группа сделала веб-страницу с удобным поиском замен на телефоне.', '2026-10-24 15:00:00', 'Проекты'),
(9, 'Вопросы к зачёту по предмету "Веб"', 'Обновили список тем для устной защиты: формы, сессии, PDO и защита вывода.', '2026-10-28 10:00:00', 'Учёба'),
(10, 'Защита проекта школьного портала', 'Команда показала каталог секций, страницу контактов и проверку форм на сервере.', '2026-10-28 10:00:00', 'Проекты'),
(11, 'Зачёт по преддипломной практике', 'Защита отчётов пройдёт в 305 аудитории. С собой нужно принести дневник.', '2026-11-02 13:00:00', 'Практика'),
(12, 'Новый проект карты учебных корпусов', 'На сайте появился прототип схемы этажей для первокурсников и гостей колледжа.', '2026-11-05 16:00:00', 'Проекты')
ON DUPLICATE KEY UPDATE
    title = VALUES(title),
    content = VALUES(content),
    created_at = VALUES(created_at),
    category = VALUES(category);

INSERT INTO contacts (id, name, email, address, working_hours) VALUES
(1, 'Редакция новостей', 'news@college.test', 'Главный корпус, каб. 205', 'Пн–Пт 09:00–16:00'),
(2, 'Отдел практики', 'practice@college.test', 'Корпус 2, каб. 108', 'Пн–Пт 10:00–15:00')
ON DUPLICATE KEY UPDATE
    name = VALUES(name),
    email = VALUES(email),
    address = VALUES(address),
    working_hours = VALUES(working_hours);

INSERT INTO users (id, name, email, password_hash, role) VALUES
(1, 'Сафин Студент', 'student@college.test', '$2y$10$pt0vf5V42yCx8agRkwVnLu1bKBCKBtGg224xN754QQW8kSydIJ7zC', 'user'),
(2, 'Редактор Новостей', 'editor@college.test', '$2y$10$urA4f4yJ5HQjJsucsCmijub4Oge4uWCR3IEYv1CfADpITB9ZhsPci', 'admin')
ON DUPLICATE KEY UPDATE
    name = VALUES(name),
    password_hash = VALUES(password_hash),
    role = VALUES(role);
