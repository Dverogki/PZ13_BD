CREATE TABLE tree_nested (
    id INT PRIMARY KEY,
    value INT NOT NULL,
    lft INT NOT NULL,
    rgt INT NOT NULL
);

INSERT INTO tree_nested (id, value, lft, rgt) VALUES
(1, 50,  1, 14),
(2, 25,  2,  7),
(3, 75,  8, 13),
(4, 10,  3,  4),
(5, 35,  5,  6),
(6, 60,  9, 10),
(7, 90, 11, 12);

SELECT 
    CONCAT(REPEAT('  ', COUNT(parent.id) - 1), node.value) AS tree
FROM tree_nested node
JOIN tree_nested parent 
  ON node.lft BETWEEN parent.lft AND parent.rgt
GROUP BY node.id, node.value, node.lft
ORDER BY node.lft;
