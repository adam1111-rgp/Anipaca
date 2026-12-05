FROM php:8.2-apache
RUN docker-php-ext-install mysqli
RUN a2enmod rewrite

# إعدادات السيرفر
RUN sed -i 's/80/${PORT}/g' /etc/apache2/sites-available/000-default.conf /etc/apache2/ports.conf
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf
RUN sed -i 's/AllowOverride None/AllowOverride All/g' /etc/apache2/apache2.conf

# نسخ الملفات
COPY . /var/www/html/

# نسخ render.php
RUN cp /var/www/html/src/ajax/comment/render.php /var/www/html/render.php

# إعدادات الوصول للمجلدات
RUN chown -R www-data:www-data /var/www/html
RUN chmod -R 755 /var/www/html

RUN echo "DirectoryIndex index.php" >> /etc/apache2/apache2.conf

ENV PORT=8080
EXPOSE ${PORT}
