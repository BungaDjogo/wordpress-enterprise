FROM wordpress:latest

RUN apt-get update && apt-get install -y \
    $PHPIZE_DEPS

RUN pecl install redis
RUN docker-php-ext-enable redis