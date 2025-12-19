#!/bin/bash

cd /var/www/html

# Настройки
DB_HOST="db"
DB_USER="root"
DB_PASS="${MYSQL_ROOT_PASSWORD:-250685}"
DB_NAME="${MYSQL_DATABASE:-prostogram}"
APP_DIR="/var/www/html"

echo "⏳ Ожидание базы данных..."
until mysqladmin ping -h "db" --silent; do
    sleep 2
done
echo "✅ База данных доступна"

# Установка PHP зависимостей
if [ ! -d vendor ]; then
  echo "📦 Установка PHP зависимостей..."
  composer install --no-interaction --prefer-dist
else
  echo "✅ PHP зависимости уже установлены"
fi

# Установка Node.js зависимостей
if [ -f package.json ] && [ ! -d node_modules ]; then
  echo "📦 Установка Node.js зависимостей..."
  npm install
else
  echo "✅ Node.js зависимости уже установлены"
fi

# Выполнение миграций, если таблицы отсутствуют
echo "🧪 Проверка таблиц в базе данных '$DB_NAME'..."
TABLE_COUNT=$(mysql -h "$DB_HOST" -u"$DB_USER" -p"$DB_PASS" -e "USE $DB_NAME; SHOW TABLES;" 2>/dev/null | wc -l)

if [ "$TABLE_COUNT" -le 1 ]; then
  echo "📂 Таблицы не найдены — выполняем миграции..."
  php artisan migrate --force
else
  echo "✅ Таблицы уже существуют — миграции не требуются."
fi

# Создание символьной ссылки public/storage -> storage/app/public
if [ ! -L public/storage ]; then
  echo "🔗 Создаём символическую ссылку public/storage → storage/app/public"
  php artisan storage:link
else
  echo "✅ Символическая ссылка уже существует"
fi

# Запускаем Vite dev-сервер
echo "🚀 Запуск Vite dev-сервера..."
npm run dev &

# Создание нового виртуального хоста
cat <<EOF > /etc/apache2/sites-available/000-default.conf
<VirtualHost *:80>
    ServerName prostogram.local
    ServerAdmin webmaster@localhost
    DocumentRoot ${APP_DIR}/public

    <Directory ${APP_DIR}/public>
        Options Indexes FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>

    ErrorLog \${APACHE_LOG_DIR}/prostogram_error.log
    CustomLog \${APACHE_LOG_DIR}/prostogram_access.log combined
</VirtualHost>
EOF

# Запуск Apache
exec apache2-foreground
