FROM wordpress:php8.2-apache

# Fix Apache MPM conflict on Railway
RUN a2dismod mpm_event mpm_worker || true && a2enmod mpm_prefork

# Copy your WordPress content (themes, plugins, uploads)
COPY wp-content /var/www/html/wp-content

# Create and set permissions for the receipts directory
RUN mkdir -p /var/www/html/public/receipts && \
    chown -R www-data:www-data /var/www/html/public/receipts && \
    chmod -R 755 /var/www/html/public/receipts

EXPOSE 80
