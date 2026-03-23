CREATE TABLE grades (
    id         serial,
    student    text    NOT NULL,
    subject    text    NOT NULL,
    grade      integer NOT NULL CHECK (grade BETWEEN 1 AND 5),
    graded_at  date    NOT NULL DEFAULT CURRENT_DATE
) PARTITION BY RANGE (grade);

CREATE TABLE grades_low
    PARTITION OF grades
    FOR VALUES FROM (1) TO (4)
    TABLESPACE ts_drj25;

CREATE TABLE grades_high
    PARTITION OF grades
    FOR VALUES FROM (4) TO (6)
    TABLESPACE ts_eud79;

INSERT INTO grades (student, subject, grade) VALUES
    ('Иванов И.И.',   'Математический анализ',  5),
    ('Иванов И.И.',   'Линейная алгебра',        4),
    ('Иванов И.И.',   'Дискретная математика',   3),
    ('Петров П.П.',   'Математический анализ',   3),
    ('Петров П.П.',   'Теория вероятностей',     4),
    ('Петров П.П.',   'Базы данных',             5),
    ('Сидорова С.С.', 'Математический анализ',   2),
    ('Сидорова С.С.', 'Линейная алгебра',        4),
    ('Сидорова С.С.', 'Дискретная математика',   5),
    ('Козлов К.К.',   'Теория вероятностей',     1),
    ('Козлов К.К.',   'Базы данных',             4),
    ('Козлов К.К.',   'Линейная алгебра',        2);


SELECT
    tableoid::regclass AS partition,
    *
FROM grades
ORDER BY grade, student;
