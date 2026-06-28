FROM php:8.2-apache

# Install des requirement pour le PDO MYSQL
RUN docker-php-ext-install pdo pdo_mysql

# ça réécrit apache
RUN a2enmod rewrite

# Copie du code source dans le répertoire web d'Apache
COPY . /var/www/html/

# Config Apache : DocumentRoot vers /public et AllowOverride pour le .htaccess
COPY apache.conf /etc/apache2/sites-available/000-default.conf

RUN chown -R www-data:www-data /var/www/html/

EXPOSE 80
