FROM php:8.3-cli

# Set TERM environment variable
ENV TERM=xterm-256color

# Install system dependencies
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libzip-dev \
    && docker-php-ext-install zip pcntl

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Set working directory
WORKDIR /app

# Copy project files
COPY . .

# Install dependencies
RUN composer update --no-interaction

# Patch Sendama Engine to allow overriding update() and render() methods
RUN find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i 's/public final function update()/public function update()/g' {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i 's/public final function render()/public function render()/g' {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i 's/public final function __construct(/public function __construct(/g' {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i 's/protected string \$name)/protected string \$name = \"scene\")/g' {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i 's/public function update(): void/public function update(float \$deltaTime): void/g' {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/system('stty cbreak -echo');/\/\/ system('stty cbreak -echo');/g" {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/system('tput reset');/\/\/ system('tput reset');/g" {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/system('stty -cbreak echo');/\/\/ system('stty -cbreak echo');/g" {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/shell_exec('stty -g')/''/g" {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/shell_exec('stty ' . self::\$previousTerminalSettings);/\/\/ shell_exec('stty ' . self::\$previousTerminalSettings);/g" {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/echo \"\\033\[H\\033\[2J\\033\[3J\";/\/\/ echo \"\\033\[H\\033\[2J\\033\[3J\";/g" {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/echo \"\\033\[c\";/\/\/ echo \"\\033\[c\";/g" {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/echo \"\\033\[?12l\";/\/\/ echo \"\\033\[?12l\";/g" {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/echo \"\\033\[?12h\";/\/\/ echo \"\\033\[?12h\";/g" {} \; && \
    find vendor/sendamaphp/engine/src -name "*.php" -type f -exec sed -i "s/echo \"\\033\[?25h\";/\/\/ echo \"\\033\[?25h\";/g" {} \;

# Create logs directory
RUN mkdir -p logs

# Run the application (demo mode for non-TTY environments)
CMD ["php", "demo.php"]
