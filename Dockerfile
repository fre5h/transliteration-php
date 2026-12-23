FROM php:8.6
RUN apt-get update && apt-get -yq \
    install \
    git \
    unzip \
    zip \
    libzip-dev \
    zlib1g-dev \
    libicu-dev \
    libtool
RUN docker-php-ext-install zip
RUN docker-php-ext-install intl
RUN docker-php-ext-install bcmath
COPY --from=ghcr.io/php/pie:bin /pie /usr/bin/pie
RUN pie install xdebug/xdebug:^3.6@alpha
RUN php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
RUN php composer-setup.php --install-dir=/usr/local/bin --filename=composer
RUN echo 'memory_limit = 512M' >> /usr/local/etc/php/php.ini
WORKDIR /var/www/lib
