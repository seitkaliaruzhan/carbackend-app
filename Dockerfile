# методичкадағы FROM eclipse-temurin:17-jdk-alpine аналогы
FROM python:3.12-slim

# Не создавать .pyc файлы и выводить логи сразу в терминал Docker
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Рабочая директория внутри контейнера
WORKDIR /app

# Копируем зависимости и устанавливаем их
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копируем весь проект Django (включая db.sqlite3 и manage.py)
COPY . .

# Открываем порт 8000 (аналог EXPOSE 8080 в методичке)
EXPOSE 8000

# Команда запуска Django-сервера при старте контейнера (аналог ENTRYPOINT)
CMD ["sh", "-c", "python manage.py migrate --noinput && gunicorn --bind 0.0.0.0:${PORT:-8000} cardatabase.wsgi:application"]