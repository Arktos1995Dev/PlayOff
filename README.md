# Playoff

Адаптивное приложение для турниров голосования. Клиент — React + TypeScript + Vite + Tailwind CSS. Сервер — Cloudflare Worker с D1 и Durable Objects/WebSocket.

## Локальный запуск

1. Установите Node.js 20 или новее и зависимости: `npm install`.
2. Создайте D1 базу: `npx wrangler d1 create playoff`.
3. Скопируйте выданный `database_id` в `wrangler.toml` вместо `REPLACE_WITH_D1_DATABASE_ID`.
4. Примените схему локально: `npx wrangler d1 migrations apply playoff --local`.
5. Соберите клиент: `npm run build`. Запустите Worker локально командой `npx wrangler dev`. Для работы над одной только вёрсткой используйте `npm run dev`.

Локальный полноценный API запускается через `npx wrangler dev --port 8788` после `npm run build` (в отдельном терминале от Vite). Vite проксирует `/api` на этот порт. D1 migration создаёт турниры, кандидатов, участников, матчи и голоса с уникальным ограничением на один голос участника в матче.

## Проверки

- `npm run build` — TypeScript и production-сборка.
- `npx tsc -p tsconfig.worker.json --noEmit` — типы Worker.
- `npm test` — unit-тесты движка для турниров из 2, 3, 4, 5, 8, 16 и 20 кандидатов, включая Reset Final.

## Деплой

1. Выполните `npx wrangler d1 create playoff` и укажите ID базы в `wrangler.toml`.
2. Примените production-миграции: `npx wrangler d1 migrations apply playoff --remote`.
3. Соберите и разверните Worker со статическими assets: `npm run deploy` (или `npm run build && npx wrangler deploy`).
4. Задайте домен через Cloudflare Workers & Pages. Worker использует D1 и Durable Objects из конфигурации Wrangler.

## Использование

На стартовой странице создайте турнир. Кандидатов указывайте по одному на строку; ссылку на изображение можно добавить после вертикальной черты: `Название | https://example.com/image.jpg`. Создатель получает секретный токен организатора, участники входят по ссылке и выбирают имя. Можно выбрать ручной/автоматический режим и таймер на 30 секунд, 1 или 2 минуты. Организатор запускает матчи и закрывает ручное голосование. При ничьей можно начать переголосование с нуля или выбрать победителя. Участников можно удалять из комнаты, а турнир — сбрасывать. Текущий матч, прогресс и сетка обновляются через WebSocket с периодическим повторным запросом при переподключении.

Токены хранятся в localStorage текущего браузера. Секрет организатора следует сохранить: он не восстанавливается из открытой ссылки.
