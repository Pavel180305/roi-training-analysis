-- ============================================================
-- ПРОЕКТ: Анализ эффективности инвестиций в программы развития (ROI)
-- Автор: [Ваше имя]
-- Описание: Оценка того, какие обучающие/тренировочные программы
-- дают наибольший прирост результата участников относительно
-- вложенных в них затрат.
-- ============================================================


-- ============================================================
-- ШАГ 1. СОЗДАНИЕ ТАБЛИЦ
-- ============================================================

-- Таблица программ обучения (курсов/тренингов)
CREATE TABLE programs (
    program_id   INTEGER PRIMARY KEY,
    program_name TEXT NOT NULL,
    category     TEXT,           -- направление (soft skills, hard skills, спорт и т.д.)
    cost         REAL NOT NULL,  -- затраты на проведение программы, руб.
    duration_weeks INTEGER       -- длительность программы в неделях
);

-- Таблица участников программ
CREATE TABLE participants (
    participant_id  INTEGER PRIMARY KEY,
    program_id      INTEGER NOT NULL,
    name            TEXT,
    score_before    REAL NOT NULL,  -- результат/балл ДО программы (шкала 0-100)
    score_after     REAL NOT NULL,  -- результат/балл ПОСЛЕ программы (шкала 0-100)
    FOREIGN KEY (program_id) REFERENCES programs(program_id)
);


-- ============================================================
-- ШАГ 2. ЗАПОЛНЕНИЕ ДАННЫМИ
-- ============================================================

INSERT INTO programs (program_id, program_name, category, cost, duration_weeks) VALUES
(1, 'Курс Excel для аналитиков',       'hard skills', 45000,  4),
(2, 'Курс английского B1-B2',          'soft skills', 80000,  12),
(3, 'Курс публичных выступлений',      'soft skills', 30000,  3),
(4, 'Курс SQL и баз данных',           'hard skills', 50000,  6),
(5, 'Курс тайм-менеджмента',           'soft skills', 15000,  2),
(6, 'Курс Python для анализа данных',  'hard skills', 90000,  10),
(7, 'Курс проектного управления',      'soft skills', 60000,  5),
(8, 'Курс финансовой грамотности',     'hard skills', 25000,  4);

INSERT INTO participants (participant_id, program_id, name, score_before, score_after) VALUES
-- Программа 1: Excel
(1, 1, 'Участник 1', 40, 62),
(2, 1, 'Участник 2', 35, 58),
(3, 1, 'Участник 3', 50, 68),
(4, 1, 'Участник 4', 45, 60),
(5, 1, 'Участник 5', 55, 70),

-- Программа 2: Английский (дорогая, но прирост скромный)
(6, 2, 'Участник 6', 40, 48),
(7, 2, 'Участник 7', 35, 44),
(8, 2, 'Участник 8', 50, 57),
(9, 2, 'Участник 9', 45, 52),
(10, 2, 'Участник 10', 30, 38),

-- Программа 3: Публичные выступления (дешёвая и эффективная)
(11, 3, 'Участник 11', 30, 55),
(12, 3, 'Участник 12', 25, 52),
(13, 3, 'Участник 13', 40, 63),
(14, 3, 'Участник 14', 35, 58),
(15, 3, 'Участник 15', 45, 68),

-- Программа 4: SQL
(16, 4, 'Участник 16', 20, 55),
(17, 4, 'Участник 17', 25, 58),
(18, 4, 'Участник 18', 15, 50),
(19, 4, 'Участник 19', 30, 62),
(20, 4, 'Участник 20', 22, 54),

-- Программа 5: Тайм-менеджмент (дешёвая, слабый эффект)
(21, 5, 'Участник 21', 50, 55),
(22, 5, 'Участник 22', 45, 49),
(23, 5, 'Участник 23', 55, 60),
(24, 5, 'Участник 24', 40, 44),
(25, 5, 'Участник 25', 48, 53),

-- Программа 6: Python (дорогая, но сильный прирост)
(26, 6, 'Участник 26', 15, 60),
(27, 6, 'Участник 27', 20, 65),
(28, 6, 'Участник 28', 10, 55),
(29, 6, 'Участник 29', 25, 68),
(30, 6, 'Участник 30', 18, 62),

-- Программа 7: Проектное управление
(31, 7, 'Участник 31', 40, 58),
(32, 7, 'Участник 32', 45, 62),
(33, 7, 'Участник 33', 35, 54),
(34, 7, 'Участник 34', 50, 66),
(35, 7, 'Участник 35', 42, 59),

-- Программа 8: Финансовая грамотность (дешёвая, хороший эффект)
(36, 8, 'Участник 36', 30, 52),
(37, 8, 'Участник 37', 35, 56),
(38, 8, 'Участник 38', 25, 48),
(39, 8, 'Участник 39', 40, 60),
(40, 8, 'Участник 40', 33, 54);


-- ============================================================
-- ШАГ 3. АНАЛИТИЧЕСКИЕ ЗАПРОСЫ
-- ============================================================

-- ------------------------------------------------------------
-- Запрос 1. Средний прирост результата по каждой программе
-- ------------------------------------------------------------
SELECT
    p.program_name,
    p.cost,
    ROUND(AVG(pt.score_after - pt.score_before), 2) AS avg_gain,
    COUNT(pt.participant_id) AS participants_count
FROM programs p
JOIN participants pt ON p.program_id = pt.program_id
GROUP BY p.program_id, p.program_name, p.cost
ORDER BY avg_gain DESC;


-- ------------------------------------------------------------
-- Запрос 2. ROI программы: прирост результата на 1000 руб. затрат
-- Логика: считаем средний суммарный прирост участников,
-- делим на затраты программы (в тыс. руб.)
-- ------------------------------------------------------------
SELECT
    p.program_name,
    p.category,
    p.cost,
    ROUND(AVG(pt.score_after - pt.score_before), 2) AS avg_gain,
    ROUND(AVG(pt.score_after - pt.score_before) / (p.cost / 1000.0), 4) AS roi_per_1000_rub
FROM programs p
JOIN participants pt ON p.program_id = pt.program_id
GROUP BY p.program_id, p.program_name, p.category, p.cost
ORDER BY roi_per_1000_rub DESC;


-- ------------------------------------------------------------
-- Запрос 3. Топ-3 самых эффективных программы (лучший ROI)
-- ------------------------------------------------------------
SELECT
    p.program_name,
    ROUND(AVG(pt.score_after - pt.score_before) / (p.cost / 1000.0), 4) AS roi_per_1000_rub
FROM programs p
JOIN participants pt ON p.program_id = pt.program_id
GROUP BY p.program_id, p.program_name
ORDER BY roi_per_1000_rub DESC
LIMIT 3;


-- ------------------------------------------------------------
-- Запрос 4. Топ-3 наименее эффективных программы (худший ROI)
-- ------------------------------------------------------------
SELECT
    p.program_name,
    ROUND(AVG(pt.score_after - pt.score_before) / (p.cost / 1000.0), 4) AS roi_per_1000_rub
FROM programs p
JOIN participants pt ON p.program_id = pt.program_id
GROUP BY p.program_id, p.program_name
ORDER BY roi_per_1000_rub ASC
LIMIT 3;


-- ------------------------------------------------------------
-- Запрос 5. Сравнение категорий программ (hard skills vs soft skills)
-- ------------------------------------------------------------
SELECT
    p.category,
    ROUND(AVG(pt.score_after - pt.score_before), 2) AS avg_gain,
    ROUND(AVG(p.cost), 2) AS avg_cost,
    ROUND(AVG(pt.score_after - pt.score_before) / (AVG(p.cost) / 1000.0), 4) AS avg_roi_per_1000_rub
FROM programs p
JOIN participants pt ON p.program_id = pt.program_id
GROUP BY p.category;


-- ------------------------------------------------------------
-- Запрос 6. Ранжирование всех программ по ROI (с использованием RANK)
-- ------------------------------------------------------------
SELECT
    program_name,
    roi_per_1000_rub,
    RANK() OVER (ORDER BY roi_per_1000_rub DESC) AS efficiency_rank
FROM (
    SELECT
        p.program_name,
        ROUND(AVG(pt.score_after - pt.score_before) / (p.cost / 1000.0), 4) AS roi_per_1000_rub
    FROM programs p
    JOIN participants pt ON p.program_id = pt.program_id
    GROUP BY p.program_id, p.program_name
);
