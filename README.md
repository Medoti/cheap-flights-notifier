# Cheap Flights Notifier — Красноярск (KJA) — Supabase + Aviasales

Кратко: готовая структура для n8n, которая мониторит Aviasales для отправки «аномально дешёвых» билетов из Красноярска (IATA: KJA) в любой город мира и постит их в соответствующий Telegram-канал (каждый город — свой канал) через одного бота.

Файлы в архиве:
1. `cheap_flights_notifier_krasnoyarsk_supabase.json` — n8n workflow (импорт). Места для подстановки ключей помечены как {{...}}.
2. `sql/init.sql` — схема БД + пример заполнения таблицы каналов (Красноярск).
3. `.env.example` — переменные окружения.
4. `fetch_aviasales_example.sh` — пример запроса к Aviasales (Travelpayouts).
5. `post_template.txt` — шаблон поста в Telegram.
6. `README.md` — этот файл.

Что нужно сделать (быстро):
1) Зарегистрируй Supabase, создай проект, запусти SQL из `sql/init.sql` (Database → SQL Editor → Run).
2) Получи Aviasales (Travelpayouts) token и вставь в n8n или .env (AVIASALES_TOKEN).
3) Подготовь Telegram-бота через @BotFather и добавь его администраторами в каналы; запиши chat_id каждого канала и внеси в таблицу `channels` (или используй UI Supabase).
4) Импортируй `cheap_flights_notifier_krasnoyarsk_supabase.json` в n8n (Workflows → Import) и настрой Credentials/Environment Variables:
   - AVIASALES_TOKEN
   - SUPABASE_CONN (Postgres connection string)
   - TELEGRAM_BOT_TOKEN
5) Запусти workflow и проверь тестовый пост.

SQL и workflow рассчитаны на поиск акций и сравнение текущей цены с медианой за 30 дней по направлению (origin KJA → destination). При падении цены ≥30% запись помечается как `should_post` и публикуется.
