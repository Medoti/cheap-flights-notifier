#!/bin/bash
# Пример запроса к Travelpayouts (Aviasales)
# Заменить YOUR_TOKEN и параметры при необходимости
TOKEN="YOUR_TOKEN"
curl "https://api.travelpayouts.com/v2/prices/latest?currency=RUB&origin=KJA&limit=100&token=${TOKEN}" | jq '.'
