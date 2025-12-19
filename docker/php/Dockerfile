FROM php:8.0-apache

# Установка зависимостей
RUN apt-get update && apt-get install -y \
    git unzip curl zip \
    default-mysql-client \
    && docker-php-ext-install pdo pdo_mysql

# Включение модулей Apache
RUN a2enmod rewrite

RUN git config --global --add safe.directory /var/www/html

# Установка Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Установка Node.js и npm
RUN curl -fsSL https://deb.nodesource.com/setup_18.x | bash - && \
    apt-get install -y nodejs

# Установка Xdebug
RUN pecl install xdebug && docker-php-ext-enable xdebug

# Копируем конфиг Xdebug
COPY ./docker/php/xdebug.ini /usr/local/etc/php/conf.d/xdebug.ini

# Копируем entrypoint
COPY ./docker/php/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /var/www/html

ENTRYPOINT ["entrypoint.sh"]
