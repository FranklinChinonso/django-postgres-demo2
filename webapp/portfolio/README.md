Django + PostgreSQL Docker Compose Demo
Docker Hub Image
docker pull 2frank/django-postgres-demo:latest

Requirements

Docker & Docker Compose installed

Optional: Python (if running outside container)

Run Locally

From the project root:

# Build and start containers
docker compose up --build

# Run Django migrations (inside web container)
docker compose exec web python manage.py migrate


The Django app will be available at:

http://localhost:8000

Test the App

Open in browser: http://localhost:8000

Or using curl:

curl http://localhost:8000


Admin access (superuser created during setup):

Username: frank
Password: <your_password>

Docker Compose Services
Service	Description
web	Django application
db	PostgreSQL database

Postgres data persists using a named volume (pgdata).

Repository Contents

Dockerfile → builds Django app image

docker-compose.yml → defines web and db services

webapp/ → Django project/app files

requirements.txt → Python dependencies

entrypoint.sh → starts Django server and waits for Postgres

README.md → instructions to build, run, and test

Push to Docker Hub
# Tag locally
docker build -t 2frank/django-postgres-demo:latest .

# Login to Docker Hub
docker login

# Push image
docker push 2frank/django-postgres-demo:latest

Minimal Test Plan

Run docker compose up --build and verify both containers (web and db) are running:

docker compose ps


Open the app at http://localhost:8000 → should show “Hello from Django + Postgres” (or the Note count if implemented).

Optionally, log in to Django admin or use curl/Postman to interact with the app.