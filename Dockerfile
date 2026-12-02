FROM php:7.4-fpm

# Copy composer.lock and composer.json
COPY composer.lock composer.json /var/www/

# Set working directory
WORKDIR /var/www

# Install dependencies
# RUN apt-get update && apt-get install -y \
#     build-essential \
#     libpng-dev \
#     libjpeg62-turbo-dev \
#     libfreetype6-dev \
#     locales \
#     zip \
#     jpegoptim optipng pngquant gifsicle \
#     unzip \
#     git \
#     curl \
#     libzip-dev

RUN sed -i 's|deb.debian.org/debian-security|archive.debian.org/debian-security|g; s|deb.debian.org/debian|archive.debian.org/debian|g' /etc/apt/sources.list \
    && apt-get -o Acquire::Check-Valid-Until=false update && apt-get install -y \
    build-essential \
    libzip-dev \
    libpng-dev \
    libjpeg62-turbo-dev \
    libxml2 \
    wget \
    nginx \
    gettext-base

# RUN pecl install xdebug-2.9.2 \
# 	&& docker-php-ext-enable xdebug \
#     && echo "xdebug.remote_enable=1" >> /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini

# Clear cache
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

# Install extensions
RUN docker-php-ext-install pdo_mysql zip exif pcntl
RUN docker-php-ext-install gd && docker-php-ext-enable gd

# Install composer
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Add user for laravel application
RUN groupadd -g 1000 www
RUN useradd -u 1000 -ms /bin/bash -g www www

# Copy existing application directory contents
COPY . /var/www

# Copy existing application directory permissions
COPY --chown=www:www . /var/www

# Install composer deps incl. dev: routes use Auth::routes() from laravel/ui (a require-dev package)
RUN composer install --optimize-autoloader --no-interaction --no-scripts && php artisan package:discover --ansi

# Nginx template + start script (nginx listens on Railway's $PORT, php-fpm on 127.0.0.1:9000)
COPY docker/nginx.conf.template /etc/nginx/nginx.conf.template
COPY docker/fpm-env.conf /usr/local/etc/php-fpm.d/zz-env.conf
COPY docker/start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh \
    && chown -R www:www /var/www/storage /var/www/bootstrap/cache

# Runs as root so nginx master can bind; php-fpm workers drop to www
EXPOSE 8080
CMD ["start.sh"]
