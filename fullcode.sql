DROP TABLE IF EXISTS subscription;
DROP TABLE IF EXISTS Readers;

CREATE TABLE Readers (
    reader_id SERIAL PRIMARY KEY,
    last_name CHARACTER VARYING(50) NOT NULL,
    first_name CHARACTER VARYING(50) NOT NULL,
    middle_name CHARACTER VARYING(50),
    birth_date DATE NOT NULL,
    passport_data CHARACTER VARYING(20) NOT NULL,
    address TEXT NOT NULL,
    phone CHARACTER VARYING(20) NOT NULL
);

CREATE TABLE subscription (
    reader_id INT NOT NULL,
    book_id INT NOT NULL,
    issue_date DATE NOT NULL,
    loan_term INT NOT NULL,
    return_mark BOOLEAN NOT NULL,
	PRIMARY KEY (reader_id, book_id, issue_date),
    FOREIGN KEY (reader_id) REFERENCES Readers (reader_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);


INSERT INTO Readers (last_name, first_name, middle_name, birth_date, passport_data, address, phone)
VALUES 
    ('Иванов', 'Иван', 'Иванович', '1990-05-15', '4510 123456', 'г. Москва, ул. Ленина, д. 10, кв. 5', '+79031234567'),
    ('Петрова', 'Анна', 'Сергеевна', '1995-08-22', '4512 654321', 'г. Москва, пр-т Мира, д. 45, кв. 12', '+79162345678'),
    ('Сидоров', 'Алексей', 'Петрович', '1988-11-03', '4509 789012', 'г. Москва, ул. Тверская, д. 8, кв. 34', '+79263456789'),
    ('Смирнова', 'Елена', 'Владимировна', '2001-02-14', '4518 345678', 'г. Москва, ул. Арбат, д. 20, кв. 7', '+79054567890'),
    ('Кузнецов', 'Дмитрий', 'Андреевич', '1985-07-30', '4505 901234', 'г. Москва, Ленинский пр-т, д. 72, кв. 89', '+79155678901'),
    ('Васильева', 'Ольга', 'Николаевна', '1992-12-19', '4514 567890', 'г. Москва, ул. Профсоюзная, д. 33, кв. 41', '+79256789012'),
    ('Попов', 'Максим', 'Олегович', '1998-04-09', '4516 112233', 'г. Москва, ул. Вавилова, д. 15, кв. 102', '+79097890123'),
    ('Новикова', 'Мария', 'Александровна', '1997-09-25', '4515 445566', 'г. Москва, Кутузовский пр-т, д. 18, кв. 56', '+79108901234'),
    ('Федоров', 'Сергей', NULL, '1983-01-12', '4503 778899', 'г. Москва, ул. Покровка, д. 27, кв. 14', '+79209012345'),
    ('Морозова', 'Татьяна', 'Дмитриевна', '2000-06-18', '4519 001122', 'г. Москва, ул. Сретенка, д. 9, кв. 23', '+79030123456');
INSERT INTO Subscription (reader_id, book_id, issue_date, loan_term, return_mark)
VALUES 
    (1, 101, '2026-10-01', 14, TRUE),
    (2, 102, '2026-10-05', 30, TRUE),
    (3, 103, '2026-10-10', 14, FALSE),
    (4, 104, '2026-10-12', 21, TRUE),
    (5, 105, '2026-10-15', 14, FALSE),
    (6, 106, '2026-10-18', 30, TRUE),
    (7, 107, '2026-10-20', 14, FALSE),
    (8, 108, '2026-10-22', 21, TRUE),
    (9, 109, '2026-10-25', 14, FALSE),
    (10, 110, '2026-10-28', 30, FALSE);





