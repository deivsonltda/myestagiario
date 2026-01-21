# PHP-FPM
FROM php:8.2-fpm-alpine AS php

# Dependências comuns
RUN apk add --no-cache nginx curl bash icu-dev oniguruma-dev libzip-dev \
  && docker-php-ext-install pdo pdo_mysql intl zip

WORKDIR /var/www/html
COPY . .

# Permissões (ajuste se usar uploads/log)
RUN mkdir -p /var/www/html/storage /var/www/html/log \
  && chown -R www-data:www-data /var/www/html

# Nginx
RUN rm -f /etc/nginx/http.d/default.conf
COPY ./_deploy/nginx.conf /etc/nginx/http.d/default.conf

EXPOSE 80

# Start nginx + php-fpm
CMD ["sh", "-lc", "php-fpm -D && nginx -g 'daemon off;'"]