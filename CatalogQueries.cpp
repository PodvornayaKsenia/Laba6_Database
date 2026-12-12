#include "CatalogQueries.h"
#include <stdexcept>

CatalogQueries::CatalogQueries(Database& db) : db(db) {
}

QStringList CatalogQueries::Names() {
	return {
		"Планеты и звёзды",
		"Ближайшие планеты",
		"Обитаемая зона",
		"Статистика методов",
		"Многопланетные системы",
		"Средняя масса",
		"Ведущая обсерватория",
		"Масса выше средней",
		"Без оценки",
		"Рейтинг обитаемости"
	};
}

QSqlQuery CatalogQueries::Run(int index) {
	const QString queries[] = {
		// Планеты и их звёзды
		R"SQL(
			SELECT p.id, p.name, s.name AS star
			FROM catalog.planets p
			INNER JOIN catalog.stars s ON s.id = p.star_id
			ORDER BY p.id
		)SQL",

		// Десять ближайших планет
		R"SQL(
			SELECT p.name, s.distance_pc
			FROM catalog.planets p
			JOIN catalog.stars s ON s.id = p.star_id
			ORDER BY s.distance_pc NULLS LAST, p.id
			LIMIT 10
		)SQL",

		// Планеты в зоне обитаемости
		R"SQL(
			SELECT p.name, h.equilibrium_k
			FROM catalog.planets p
			JOIN catalog.habitability h ON h.planet_id = p.id
			WHERE h.in_zone
			ORDER BY p.name
		)SQL",

		// Количество планет по методам
		R"SQL(
			SELECT m.name, count(p.id) AS total
			FROM catalog.methods m
			LEFT JOIN catalog.planets p ON p.method_id = m.id
			GROUP BY m.id
			ORDER BY total DESC, m.name
		)SQL",

		// Звёзды с более чем двумя планетами
		R"SQL(
			SELECT s.name, count(p.id) AS total
			FROM catalog.stars s
			JOIN catalog.planets p ON p.star_id = s.id
			GROUP BY s.id
			HAVING count(p.id) > 2
			ORDER BY total DESC, s.name
		)SQL",

		// Средняя масса планет 
		R"SQL(
			SELECT m.name, round(avg(p.mass), 2) AS avg_mass
			FROM catalog.methods m
			JOIN catalog.planets p ON p.method_id = m.id
			GROUP BY m.id
			ORDER BY m.name
		)SQL",

		// Самая результативная обсерватория
		R"SQL(
			SELECT o.name, count(p.id) AS total
			FROM catalog.planets p
			RIGHT JOIN catalog.observatories o ON o.id = p.observatory_id
			GROUP BY o.id
			ORDER BY total DESC, o.name
			LIMIT 1
		)SQL",

		// Планеты с массой выше средней
		R"SQL(
			SELECT name, mass
			FROM catalog.planets
			WHERE mass > (
				SELECT avg(mass)
				FROM catalog.planets
			)
			ORDER BY mass DESC, name
		)SQL",

		// Планеты без записи обитаемости
		R"SQL(
			SELECT p.name
			FROM catalog.planets p
			LEFT JOIN catalog.habitability h ON h.planet_id = p.id
			WHERE h.planet_id IS NULL
			ORDER BY p.name
		)SQL",

		// Рейтинг обитаемости планет
		R"SQL(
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
			ORDER BY a.score DESC NULLS LAST, p.name
		)SQL"
	};

	if (index < 0 || index >= 10)
		throw std::runtime_error("Неизвестный запрос");

	return db.Execute(queries[index]);
}