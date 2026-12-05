FROM php:8.2-apache
RUN docker-php-ext-install mysqli
# تفعيل mod_rewrite (مهم لملفات .htaccess)
RUN a2enmod rewrite
# نسخ ملفات المشروع
COPY . /var/www/html/
# إخبار Apache بالاستماع على المنفذ الذي يحدده Railway
RUN sed -i 's/80/${PORT}/g' /etc/apache2/sites-available/000-default.conf /etc/apache2/ports.conf
# تعيين متغير البيئة الافتراضي
ENV PORT=8080
EXPOSE ${PORT}
