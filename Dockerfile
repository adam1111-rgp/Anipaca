FROM php:8.2-apache
RUN docker-php-ext-install mysqli
RUN a2enmod rewrite

# نضبط السيرفر عشان يدور على الملفات في المسار الصح
RUN sed -i 's/80/${PORT}/g' /etc/apache2/sites-available/000-default.conf /etc/apache2/ports.conf
RUN echo "ServerName localhost" >> /etc/apache2/apache2.conf

COPY . /var/www/html/

# السر هنا: نعمل نسخة من render.php في المسار الرئيسي عشان الكود يلاقيه
RUN cp /var/www/html/src/ajax/comment/render.php /var/www/html/render.php

ENV PORT=8080
EXPOSE ${PORT}
