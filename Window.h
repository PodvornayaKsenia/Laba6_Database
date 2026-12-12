#pragma once
#include <QMainWindow>
#include <QTableWidget>
#include <QComboBox>
#include <QLabel>
#include "Database.h"
#include "CatalogQueries.h"

class Window : public QMainWindow {
	public:
		Database& db;
		CatalogQueries queries;

		QComboBox* reports = nullptr;
		QTableWidget* result = nullptr;
		QLabel* status = nullptr;

		Window(Database& db);

		void Show(QSqlQuery query);
		void Run();
};