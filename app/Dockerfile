FROM php:8.4-cli-alpine

RUN docker-php-ext-install pdo_mysql

WORKDIR /app

COPY index.php ./

CMD ["php", "-S", "0.0.0.0:3000"]
