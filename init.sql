-- Инициализация БД для проекта Cheap Flights Notifier (Красноярск)
CREATE TABLE IF NOT EXISTS flight_price_history (
  id SERIAL PRIMARY KEY,
  source TEXT NOT NULL,
  origin TEXT NOT NULL,
  destination TEXT NOT NULL,
  depart_date DATE,
  return_date DATE,
  price INTEGER NOT NULL,
  currency TEXT DEFAULT 'RUB',
  airline TEXT,
  link TEXT,
  hash TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_origin_dest_date ON flight_price_history (origin, destination, depart_date);
CREATE INDEX IF NOT EXISTS idx_hash ON flight_price_history (hash);

-- Таблица каналов: один канал = один город/игрок
CREATE TABLE IF NOT EXISTS channels (
  id SERIAL PRIMARY KEY,
  city TEXT NOT NULL,      -- 'Krasnoyarsk'
  origin_iata TEXT NOT NULL, -- 'KJA'
  telegram_chat_id TEXT NOT NULL, -- '@channel_or_numeric_id' (placeholder)
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Пример: заполни telegram_chat_id позже через UI Supabase
INSERT INTO channels (city, origin_iata, telegram_chat_id) VALUES ('Krasnoyarsk', 'KJA', '@replace_with_channel_id');

-- Функция/запрос для получения медианы за 30 дней
-- SELECT percentile_cont(0.5) WITHIN GROUP (ORDER BY price) AS median_price
-- FROM flight_price_history
-- WHERE origin = $1 AND destination = $2 AND created_at >= now() - interval '30 days';
-- Срабатывание сделки: current_price <= 0.7 * median_price
