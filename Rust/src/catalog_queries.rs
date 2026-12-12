pub const NAMES: [&str; 10] = [
    "Планеты и звёзды",
    "Ближайшие планеты",
    "Обитаемая зона",
    "Статистика методов",
    "Многопланетные системы",
    "Средняя масса",
    "Ведущая обсерватория",
    "Масса выше средней",
    "Без оценки",
    "Рейтинг обитаемости",
];

pub fn get_query(index: usize) -> Option<&'static str> {
    include_str!("../sql/queries.sql")
        .split(';')
        .map(str::trim)
        .filter(|query| !query.is_empty())
        .nth(index)
}
