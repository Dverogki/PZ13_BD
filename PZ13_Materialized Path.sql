DROP TABLE IF EXISTS tree_path;

CREATE TABLE tree_path (
    id INT PRIMARY KEY,
    `value` INT NOT NULL,
    path VARCHAR(100) NOT NULL
);

INSERT INTO tree_path (id, `value`, path) VALUES
(1, 50, '1/'),
(2, 25, '1/2/'),
(3, 75, '1/3/'),
(4, 10, '1/2/4/'),
(5, 35, '1/2/5/'),
(6, 60, '1/3/6/'),
(7, 90, '1/3/7/');

SELECT 
    CONCAT(REPEAT('  ', LENGTH(path) - LENGTH(REPLACE(path, '/', '')) - 1), `value`) AS tree
FROM tree_path 
WHERE path LIKE '1/%'
ORDER BY path;

