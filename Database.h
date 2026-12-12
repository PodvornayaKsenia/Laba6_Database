#pragma once
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QVariant>
#include <QVariantList>
#include <QString>

class Database {
	public:
		QSqlDatabase db;
		Database();
		~Database();
		void Connect(const QString& host, const QString& password);
		QSqlQuery Execute(const QString& sql, const QVariantList& values = {});
		
};
