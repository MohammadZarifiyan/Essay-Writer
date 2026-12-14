#!/bin/sh
set -e

# Cache framework bootstrap files
su -s /bin/sh -c "php artisan optimize --no-interaction" www-data

# Ensure storage link exists
su -s /bin/sh -c "php artisan storage:link --no-interaction" www-data

# Run the default command
exec "$@"
