FROM php:8.3-fpm-alpine

# Install build dependencies and system dependencies
RUN apk add --no-cache \
    bash \
    git \
    curl \
    icu-dev \
    libzip-dev \
    libpng-dev \
    libjpeg-turbo-dev \
    freetype-dev \
    nodejs \
    npm \
    chromium \
    chromium-chromedriver \
    $PHPIZE_DEPS

# Install PHP extensions
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) \
        intl \
        pdo_mysql \
        zip \
        gd \
        exif \
        opcache \
    && apk del $PHPIZE_DEPS

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Set working directory
WORKDIR /app

# Configure PHP
RUN echo "memory_limit=1G" > /usr/local/etc/php/conf.d/memory.ini \
    && echo "date.timezone=UTC" > /usr/local/etc/php/conf.d/timezone.ini

# Set Chrome/Chromium environment for Behat
ENV PANTHER_NO_SANDBOX=1
ENV PANTHER_CHROME_DRIVER_BINARY=/usr/bin/chromedriver
ENV PANTHER_WEB_SERVER_PORT=8080

# Copy application files
COPY . /app

# Copy Docker-specific .env file for tests
RUN cp .env.docker tests/TestApplication/.env

# Install dependencies (update lock file for PHP 8.3 compatibility)
RUN composer update --no-interaction --no-scripts --prefer-dist

# Expose port for web server
EXPOSE 8080

CMD ["php-fpm"]
