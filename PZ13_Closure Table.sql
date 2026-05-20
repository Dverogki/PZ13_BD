CREATE TABLE tree_c_nodes (
    id INT PRIMARY KEY,
    value INT NOT NULL
);

CREATE TABLE tree_c_paths (
    ancestor INT,
    descendant INT,
    depth INT,
    PRIMARY KEY (ancestor, descendant)
);

INSERT INTO tree_c_nodes (id, value) VALUES
(1, 50), (2, 25), (3, 75), (4, 10), (5, 35), (6, 60), (7, 90);

INSERT INTO tree_c_paths (ancestor, descendant, depth) VALUES
(1,1,0),(2,2,0),(3,3,0),(4,4,0),(5,5,0),(6,6,0),(7,7,0),
(1,2,1),(1,3,1),(2,4,1),(2,5,1),(3,6,1),(3,7,1),
(1,4,2),(1,5,2),(1,6,2),(1,7,2);

SELECT 
    CONCAT(REPEAT('  ', p.depth), n.value) AS tree
FROM tree_c_nodes n
JOIN tree_c_paths p ON n.id = p.descendant
WHERE p.ancestor = 1
ORDER BY p.depth, n.value;
