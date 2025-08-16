#!/bin/bash
set -e

# Vérification des migrations
python manage.py makemigrations --check --dry-run || python manage.py makemigrations

# Application des migrations
python manage.py migrate

# Collecte des statics
python manage.py collectstatic --noinput

# Lancement avec Gunicorn
exec gunicorn zabantu.wsgi:application --bind 0.0.0.0:$PORT