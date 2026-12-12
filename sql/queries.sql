
-- 1. Планеты и их звёзды (INNER JOIN)
SELECT p.id, p.name, s.name AS star
FROM catalog.planets p
INNER JOIN catalog.stars s ON s.id = p.star_id
ORDER BY p.id;

-- 2. Десять ближайших планет (LIMIT)
SELECT p.name, s.distance_pc
FROM catalog.planets p
JOIN catalog.stars s ON s.id = p.star_id
ORDER BY s.distance_pc NULLS LAST, p.id
LIMIT 10;

-- 3. Планеты в зоне обитаемости (WHERE)
SELECT p.name, h.equilibrium_k
FROM catalog.planets p
JOIN catalog.habitability h ON h.planet_id = p.id
WHERE h.in_zone
ORDER BY p.name;

-- 4. Количество планет по методам (LEFT JOIN, COUNT)
SELECT m.name, count(p.id) AS total
FROM catalog.methods m
LEFT JOIN catalog.planets p ON p.method_id = m.id
GROUP BY m.id
ORDER BY total DESC, m.name;

-- 5. Звёзды с более чем двумя планетами (HAVING)
SELECT s.name, count(p.id) AS total
FROM catalog.stars s
JOIN catalog.planets p ON p.star_id = s.id
GROUP BY s.id
HAVING count(p.id) > 2
ORDER BY total DESC, s.name;

-- 6. Средняя масса планет по методам (AVG, ROUND)
SELECT m.name, round(avg(p.mass), 2) AS avg_mass
FROM catalog.methods m
JOIN catalog.planets p ON p.method_id = m.id
GROUP BY m.id
ORDER BY m.name;

-- 7. Самая результативная обсерватория (RIGHT JOIN)
SELECT o.name, count(p.id) AS total
FROM catalog.planets p
RIGHT JOIN catalog.observatories o ON o.id = p.observatory_id
GROUP BY o.id
ORDER BY total DESC, o.name
LIMIT 1;

-- 8. Планеты с массой выше средней (подзапрос)
SELECT name, mass
FROM catalog.planets
WHERE mass > (
    SELECT avg(mass)
    FROM catalog.planets
)
ORDER BY mass DESC, name;

-- 9. Планеты без оценки обитаемости (IS NULL)
SELECT p.name
FROM catalog.planets p
LEFT JOIN catalog.habitability h ON h.planet_id = p.id
WHERE h.planet_id IS NULL
ORDER BY p.name;

-- 10. Рейтинг обитаемости планет (CASE)
SELECT p.name,
    s.name AS star,
    m.name AS method,
    o.name AS observatory,
    a.score,
    CASE
        WHEN a.score IS NULL THEN 'Unknown'
        WHEN a.score >= 70 THEN 'High'
        WHEN a.score >= 40 THEN 'Medium'
        ELSE 'Low'
    END AS category
FROM catalog.planets p
JOIN catalog.stars s ON s.id = p.star_id
JOIN catalog.methods m ON m.id = p.method_id
LEFT JOIN catalog.observatories o ON o.id = p.observatory_id
JOIN catalog.assessment a ON a.id = p.id
ORDER BY a.score DESC NULLS LAST, p.name;
