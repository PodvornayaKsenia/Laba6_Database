mod catalog_queries;
mod database;
mod window;

fn main() -> eframe::Result<()> {
    use eframe::egui;

    let options = eframe::NativeOptions {
        viewport: egui::ViewportBuilder::default()
            .with_inner_size([900.0, 550.0]),
        ..Default::default()
    };

    eframe::run_native(
        "Каталог экзопланет",
        options,
        Box::new(|cc| {
            let mut fonts = egui::FontDefinitions::default();
            if let Ok(data) = std::fs::read("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf") {
                fonts.font_data.insert(
                    "dejavu".to_owned(),
                    egui::FontData::from_owned(data).into(),
                );
                fonts.families
                    .entry(egui::FontFamily::Proportional)
                    .or_default()
                    .insert(0, "dejavu".to_owned());
                cc.egui_ctx.set_fonts(fonts);
            }
            Ok(Box::new(window::Window::new()))
        }),
    )
}
