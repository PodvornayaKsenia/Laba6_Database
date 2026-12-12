#include <QApplication>
#include <QInputDialog>
#include <QLineEdit>
#include <QMessageBox>
#include "Database.h"
#include "Window.h"
#include <exception>

int main(int argc, char* argv[]) {
	QApplication app(argc,argv);
	bool ok=false;
	QString password=QInputDialog::getText(nullptr,"PostgreSQL","Пароль роли exoplanet_app:",QLineEdit::Password,QString(),&ok);
	if(!ok) return 0;
	try {
		Database db;
		db.Connect("127.0.0.1",password);
		password.clear();
		Window window(db);
		window.show();
		return app.exec();
	} catch(const std::exception& error) {
		QMessageBox::critical(nullptr,"Ошибка",QString::fromUtf8(error.what()));
		return 1;
	}
}
