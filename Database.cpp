#include "Database.h"
#include <QSqlError>
#include <stdexcept>

Database::Database() : db(QSqlDatabase::addDatabase("QPSQL", "catalog_connection")) {}
Database::~Database() {
	db.close();
	db = QSqlDatabase();
	QSqlDatabase::removeDatabase("catalog_connection");
}
void Database::Connect(const QString& host, const QString& password) {
	db.setHostName(host);
	db.setPort(5432);
	db.setDatabaseName("exoplanets");
	db.setUserName("exoplanet_app");
	db.setConnectOptions("connect_timeout=5");
	if (!db.open("exoplanet_app", password))
		throw std::runtime_error("Не удалось подключиться к PostgreSQL. Проверьте пароль, сервер и драйвер QPSQL.");
	QSqlQuery query(db);
	if (!query.exec("SET statement_timeout = 5000"))
		throw std::runtime_error(query.lastError().text().toStdString());
}
QSqlQuery Database::Execute(const QString& sql, const QVariantList& values) {
	QSqlQuery query(db);
	if (!query.prepare(sql)) throw std::runtime_error(query.lastError().text().toStdString());
	for (const QVariant& value : values) query.addBindValue(value);
	if (!query.exec()) throw std::runtime_error(query.lastError().text().toStdString());
	return query;
}
void Database::Begin() { if (!db.transaction()) throw std::runtime_error("Ошибка начала транзакции"); }
void Database::Commit() { if (!db.commit()) throw std::runtime_error("Ошибка подтверждения транзакции"); }
void Database::Rollback() { db.rollback(); }
