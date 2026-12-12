#pragma once
#include "Database.h"
#include <QStringList>

class CatalogQueries {
	public:
		Database& db;
		CatalogQueries(Database& db);
		static QStringList Names();
		QSqlQuery Run(int index);
		QSqlQuery Table(int index);
};
