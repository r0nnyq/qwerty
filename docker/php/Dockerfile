FROM php:8.5-fpm-bookworm

# Системные зависимости для компиляции расширений PHP и работы Composer
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    curl \
    unzip \
    g++ \
    zlib1g-dev \
    libicu-dev \
    libzip-dev \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libpng-dev \
    libwebp-dev \
    libonig-dev \
    && rm -rf /var/lib/apt/lists/*

# Настройка и установка требуемых расширений PHP 8.5
# Примечание: mbstring, openssl, fileinfo и opcache встроены в базовый образ / ядро PHP 8.5
RUN docker-php-ext-configure gd \
        --with-freetype \
        --with-jpeg \
        --with-webp \
    && docker-php-ext-configure intl \
    && docker-php-ext-install -j"$(nproc)" \
        bcmath \
        intl \
        pdo_mysql \
        zip \
        gd \
        exif \
        pcntl

# Жёсткая проверка наличия всех обязательных расширений на этапе сборки образа
RUN php -r ' \
    $required = ["bcmath", "intl", "pdo_mysql", "mbstring", "openssl", "fileinfo", "zip", "gd", "exif", "pcntl"]; \
    foreach ($required as $ext) { \
        if (!extension_loaded($ext)) { \
            fwrite(STDERR, "Missing required PHP extension: {$ext}\n"); \
            exit(1); \
        } \
    } \
'

# Установка Composer 2 из официального образа
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Конфигурация PHP и entrypoint для прав на storage и bootstrap/cache
COPY docker/php/php.ini /usr/local/etc/php/conf.d/99-app.ini
COPY docker/php/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/bin/entrypoint.sh \
    && chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /var/www/html

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["php-fpm"]
