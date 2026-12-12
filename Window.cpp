#include "Window.h"
#include <QWidget>
#include <QVBoxLayout>
#include <QPushButton>
#include <QHeaderView>
#include <QSqlRecord>
#include <QMessageBox>
#include <QAbstractItemView>
#include <exception>

Window::Window(Database& db) : db(db), queries(db) {
	setWindowTitle("Каталог экзопланет");
	resize(900, 600);

	QWidget* central = new QWidget(this);
	QVBoxLayout* layout = new QVBoxLayout(central);

	reports = new QComboBox();
	reports->addItems(CatalogQueries::Names());

	QPushButton* run = new QPushButton("Выполнить запрос");

	result = new QTableWidget();
	result->setEditTriggers(QAbstractItemView::NoEditTriggers);
	result->horizontalHeader()->setSectionResizeMode(
		QHeaderView::Stretch);

	status = new QLabel("Выберите и выполните запрос");

	layout->addWidget(new QLabel("Выберите запрос:"));
	layout->addWidget(reports);
	layout->addWidget(run);
	layout->addWidget(result);
	layout->addWidget(status);

	setCentralWidget(central);

	connect(run, &QPushButton::clicked,
		this, &Window::Run);

	connect(reports, &QComboBox::currentIndexChanged,
		this, [this](int) {
			result->clear();
			result->setRowCount(0);
			result->setColumnCount(0);
			status->setText("Выберите и выполните запрос");
		});
}

void Window::Show(QSqlQuery query) {
	result->clear();
	result->setRowCount(0);

	int columns = query.record().count();
	result->setColumnCount(columns);

	QStringList headers;

	for (int i = 0; i < columns; i++)
		headers.append(query.record().fieldName(i));

	result->setHorizontalHeaderLabels(headers);

	int row = 0;

	while (query.next()) {
		result->insertRow(row);

		for (int i = 0; i < columns; i++) {
			QString value = query.value(i).isNull()
				? "NULL"
				: query.value(i).toString();

			result->setItem(row, i,
				new QTableWidgetItem(value));
		}

		row++;
	}

	status->setText("Запрос выполнен. Получено строк: " +
		QString::number(row));
}

void Window::Run() {
	try {
		Show(queries.Run(reports->currentIndex()));
	}
	catch (const std::exception& error) {
		status->setText("Ошибка выполнения запроса");

		QMessageBox::critical(this, "Ошибка",
			QString::fromUtf8(error.what()));
	}
}