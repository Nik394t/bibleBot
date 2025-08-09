# 🚀 Руководство по развертыванию Bible Reading Bot

## 📋 Требования

- **Node.js** 16+ 
- **npm** 6+
- **PM2** (рекомендуется для продакшена)
- **Docker** (опционально)

## 🛠 Быстрое развертывание

### 1. Автоматическое развертывание
```bash
chmod +x deploy.sh
./deploy.sh
```

### 2. Ручное развертывание

#### Шаг 1: Установка зависимостей
```bash
npm install
```

#### Шаг 2: Настройка окружения
```bash
cp .env.example .env
nano .env  # Отредактируйте файл
```

#### Шаг 3: Запуск
```bash
# Простой запуск
npm start

# С PM2 (рекомендуется)
npm run pm2-start
```

## 🐳 Развертывание с Docker

### Docker Compose (рекомендуется)
```bash
# Создайте .env файл
cp .env.example .env
nano .env

# Запуск
docker-compose up -d

# Просмотр логов
docker-compose logs -f

# Остановка
docker-compose down
```

### Обычный Docker
```bash
# Сборка образа
docker build -t bible-bot .

# Запуск контейнера
docker run -d \
  --name bible-bot \
  --env-file .env \
  -v $(pwd)/data:/app/data \
  -v $(pwd)/logs:/app/logs \
  bible-bot
```

## ⚙️ Конфигурация

### Переменные окружения (.env)

| Переменная | Описание | Обязательная |
|------------|----------|--------------|
| `BOT_TOKEN` | Токен Telegram бота от @BotFather | ✅ |
| `GROUP_CHAT_ID` | ID группового чата для уведомлений | ❌ |
| `NODE_ENV` | Окружение (production/development) | ❌ |
| `DEFAULT_TIMEZONE` | Часовой пояс по умолчанию | ❌ |
| `DEFAULT_NOTIFICATION_TIME` | Время уведомлений по умолчанию | ❌ |

### Получение токена бота
1. Найдите @BotFather в Telegram
2. Отправьте `/newbot`
3. Следуйте инструкциям
4. Скопируйте токен в `.env` файл

### Получение ID группы (опционально)
1. Добавьте бота в группу
2. Отправьте любое сообщение в группу
3. Перейдите по ссылке: `https://api.telegram.org/bot<YOUR_BOT_TOKEN>/getUpdates`
4. Найдите `"chat":{"id":-XXXXXXXXX` - это ID группы

## 🔧 Управление с PM2

```bash
# Запуск
npm run pm2-start

# Статус
npm run pm2-status

# Логи
npm run pm2-logs

# Перезапуск
npm run pm2-restart

# Остановка
npm run pm2-stop

# Удаление
npm run pm2-delete
```

## 📊 Мониторинг

### Логи
```bash
# PM2 логи
pm2 logs bible-bot

# Docker логи
docker-compose logs -f

# Файлы логов
tail -f logs/combined.log
tail -f logs/err.log
tail -f logs/out.log
```

### Статус
```bash
# PM2
pm2 status

# Docker
docker ps
docker-compose ps
```

## 🔄 Обновление

### С PM2
```bash
git pull
npm install
npm run pm2-restart
```

### С Docker
```bash
git pull
docker-compose down
docker-compose build
docker-compose up -d
```

## 🛡 Безопасность

1. **Никогда не коммитьте .env файл**
2. **Используйте HTTPS для webhook (если используете)**
3. **Регулярно обновляйте зависимости**
4. **Мониторьте логи на предмет ошибок**

## 🚨 Устранение неполадок

### Бот не отвечает
```bash
# Проверьте статус
pm2 status
# или
docker ps

# Проверьте логи
pm2 logs bible-bot
# или
docker-compose logs
```

### Ошибки базы данных
```bash
# Проверьте права доступа к файлу БД
ls -la bible_bot.db

# Пересоздайте БД (ВНИМАНИЕ: удалит все данные)
rm bible_bot.db
npm start
```

### Проблемы с зависимостями
```bash
# Очистите кэш и переустановите
rm -rf node_modules package-lock.json
npm install
```

## 📞 Поддержка

При возникновении проблем:

1. Проверьте логи
2. Убедитесь, что все переменные окружения настроены
3. Проверьте, что токен бота действителен
4. Убедитесь, что бот добавлен в группу (если используется GROUP_CHAT_ID)

## 🎯 Полезные команды

```bash
# Проверка синтаксиса
node -c bot.js

# Тестирование конфигурации
./deploy.sh test

# Просмотр процессов Node.js
ps aux | grep node

# Остановка всех процессов бота
pkill -f "node bot.js"
```

## 📁 Структура проекта

```
bible-reading-bot/
├── bot.js                 # Основной файл бота
├── reading_plan.json      # План чтения на 365 дней
├── package.json           # Зависимости и скрипты
├── ecosystem.config.js    # Конфигурация PM2
├── docker-compose.yml     # Docker Compose конфигурация
├── Dockerfile            # Docker образ
├── deploy.sh             # Скрипт развертывания
├── .env.example          # Пример переменных окружения
├── .env                  # Ваши переменные окружения (не коммитится)
├── logs/                 # Логи приложения
├── data/                 # Данные приложения
└── bible_bot.db          # База данных SQLite
```