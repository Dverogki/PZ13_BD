CREATE TABLE tree_adj (
    id INT PRIMARY KEY,
    parent_id INT,
    value INT NOT NULL
);

INSERT INTO tree_adj (id, parent_id, value) VALUES
(1, NULL, 50),
(2, 1, 25),
(3, 1, 75),
(4, 2, 10),
(5, 2, 35),
(6, 3, 60),
(7, 3, 90);

WITH RECURSIVE tree_view AS (
    SELECT id, parent_id, value, 0 AS level, CAST(value AS CHAR(200)) AS path
    FROM tree_adj WHERE parent_id IS NULL
    UNION ALL
    SELECT t.id, t.parent_id, t.value, tv.level + 1, 
           CONCAT(tv.path, ' -> ', t.value)
    FROM tree_adj t
    JOIN tree_view tv ON t.parent_id = tv.id
)
SELECT CONCAT(REPEAT('  ', level), value) AS tree 
FROM tree_view 
ORDER BY path;
