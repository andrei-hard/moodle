FROM php:8.2-fpm

RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y \
        cron nginx apt-transport-https libfreetype6-dev libjpeg62-turbo-dev \
        libmcrypt-dev libpng-dev libxml2-dev libicu-dev libpq-dev \
        gnupg2 vim openssl locales tzdata git libzip-dev \
        libmemcached-dev  libldap2-dev libltdl-dev \
    && docker-php-ext-install -j$(nproc) zip intl \
        soap opcache pdo_pgsql pdo_mysql pgsql \
        mysqli exif ldap \
    && docker-php-ext-configure gd \
            --with-freetype \
            --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

WORKDIR /var/www/html

ENTRYPOINT ["/entrypoint.sh"]