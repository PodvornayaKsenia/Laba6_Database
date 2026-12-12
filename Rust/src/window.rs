use crate::catalog_queries::{get_query, NAMES};
use crate::database::{Database, QueryResult};
use eframe::egui;

pub struct Window {
    db: Option<Database>,
    password: String,
    index: usize,
    result: Option<QueryResult>,
    status: String,
}

impl Window {
    pub fn new() -> Self {
        Self {
            db: None,
            password: String::new(),
            index: 0,
            result: None,
            status: String::new(),
        }
    }

    fn connect(&mut self) {
        match Database::connect(&self.password) {
            Ok(db) => {
                self.db = Some(db);
                self.status = String::new();
            }
            Err(error) => self.status = format!("Ошибка подключения: {error}"),
        }
        self.password.clear();
    }

    fn run(&mut self) {
        self.result = None;
        if let (Some(db), Some(sql)) = (&mut self.db, get_query(self.index)) {
            match db.execute(sql) {
                Ok(result) => {
                    self.status = format!("Получено строк: {}", result.rows.len());
                    self.result = Some(result);
                }
                Err(error) => self.status = format!("Ошибка запроса: {error}"),
            }
        }
    }

    fn show_login(&mut self, ui: &mut egui::Ui) {
        ui.heading("Подключение к PostgreSQL");
        ui.label("Пароль пользователя exoplanet_app");
        let input = ui.add(
            egui::TextEdit::singleline(&mut self.password).password(true),
        );

        let enter = input.lost_focus()
            && ui.input(|input| input.key_pressed(egui::Key::Enter));
        if ui.button("Подключиться").clicked() || enter {
            self.connect();
        }
        ui.label(&self.status);
    }

    fn show_queries(&mut self, ui: &mut egui::Ui) {
        let previous = self.index;
        egui::ComboBox::from_id_salt("queries")
            .selected_text(NAMES[self.index])
            .show_ui(ui, |ui| {
                for (index, name) in NAMES.iter().enumerate() {
                    ui.selectable_value(&mut self.index, index, *name);
                }
            });

        if previous != self.index {
            self.result = None;
            self.status.clear();
        }

        if ui.button("Выполнить запрос").clicked() {
            self.run();
        }

        ui.label(&self.status);
        ui.separator();

        self.show_result(ui);
    }

    fn show_result(&self, ui: &mut egui::Ui) {
        if let Some(result) = &self.result {
            egui::ScrollArea::both().show(ui, |ui| {
                egui::Grid::new("result").striped(true).show(ui, |ui| {
                    for column in &result.columns {
                        ui.strong(column);
                    }
                    ui.end_row();

                    for row in &result.rows {
                        for value in row {
                            ui.label(value);
                        }
                        ui.end_row();
                    }
                });
            });
        }
    }
}

impl eframe::App for Window {
    fn update(&mut self, ctx: &egui::Context, _: &mut eframe::Frame) {
        egui::CentralPanel::default().show(ctx, |ui| {
            if self.db.is_none() {
                self.show_login(ui);
            } else {
                self.show_queries(ui);
            }
        });
    }
}
