#!/bin/sh

echo "Waiting for Postgres..."
while ! nc -z db 5432; do
  sleep 1
done

echo "Postgres is available - running migrations"
python webapp/manage.py migrate
python webapp/manage.py runserver 0.0.0.0:8000
