FROM wordpress:6.9.4-php8.4-apache

# Install system dependencies + Composer
RUN apt-get update && apt-get install -y \
    curl \
    unzip \
    git \
    && curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Copy composer files
COPY composer.json composer.lock* /var/www/html/

# Install plugins via Composer into wp-content/plugins
WORKDIR /var/www/html
RUN composer install --no-dev --optimize-autoloader --no-interaction

EXPOSE 80