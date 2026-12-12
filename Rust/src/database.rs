use postgres::{Client, Config, NoTls};
use std::time::Duration;

pub struct Database {
    client: Client,
}

pub struct QueryResult {
    pub columns: Vec<String>,
    pub rows: Vec<Vec<String>>,
}

impl Database {
    pub fn connect(password: &str) -> Result<Self, postgres::Error> {
        let mut client = Config::new()
            .host("127.0.0.1")
            .port(5432)
            .dbname("exoplanets")
            .user("exoplanet_app")
            .password(password)
            .connect_timeout(Duration::from_secs(5))
            .connect(NoTls)?;

        client.batch_execute("SET statement_timeout = 5000")?;

        Ok(Self { client })
    }

    pub fn execute(&mut self, sql: &str) -> Result<QueryResult, postgres::Error> {
        let statement = self.client.prepare(sql)?;

        let columns: Vec<String> = statement
            .columns()
            .iter()
            .map(|column| column.name().to_owned())
            .collect();
        let mut rows = Vec::new();

        for message in self.client.simple_query(sql)? {
            if let postgres::SimpleQueryMessage::Row(row) = message {
                let mut values = Vec::new();

                for index in 0..row.len() {
                    let value = row.get(index).unwrap_or("NULL");
                    values.push(value.to_owned());
                }

                rows.push(values);
            }
        }

        Ok(QueryResult { columns, rows })
    }
}
