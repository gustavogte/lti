# Django Project Scaffolding - Setup Commands

This document contains all terminal commands needed to manually create the Django project structure as specified in this change proposal.

## Prerequisites

Ensure you have:
- Python 3.11+ installed
- Django installed (or will be installed via requirements.txt)
- Django REST Framework available
- PostgreSQL running in Docker (or accessible)
- Virtual environment activated

## Commands

### 1. Create Django Project

```bash
# From project root directory
django-admin startproject lti .
```

**Note**: The `.` at the end creates the project in the current directory rather than a subdirectory.

This creates:
- `lti/` directory with project settings
- `manage.py` at project root

### 2. Create Django App with DDD Structure

```bash
# Create the app (e.g., 'ats' for ATS domain)
python manage.py startapp ats

# Create DDD layer directories within the app
mkdir -p ats/domain
mkdir -p ats/application
mkdir -p ats/infrastructure
mkdir -p ats/api

# Create __init__.py files for each layer
touch ats/domain/__init__.py
touch ats/application/__init__.py
touch ats/infrastructure/__init__.py
touch ats/api/__init__.py
```

### 3. Create Spec Directory

```bash
# Create spec directory at project root
mkdir -p spec

# Create initial skeleton file
touch spec/ats.yaml
```

### 4. Create .env file

Create a `.env` file in the project root (or copy from `.env.example`):

```bash
# Copy the example file
cp .env.example .env

# Or create manually
cat > .env << 'EOF'
# Django Settings
SECRET_KEY=your-secret-key-change-this-in-production
DEBUG=True

# PostgreSQL Database Configuration
DB_NAME=lti_db
DB_USER=lti_user
DB_PASSWORD=lti_password
DB_HOST=localhost
DB_PORT=5432
EOF
```

**Important**: Generate a secure SECRET_KEY:
```bash
python -c "from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())"
```

Then update the `SECRET_KEY` value in your `.env` file.

### 5. Update settings.py for DRF and PostgreSQL

Add to `lti/settings.py` (at the top, after imports):

```python
# Load environment variables from .env file
from dotenv import load_dotenv
load_dotenv()

import os
```

Then update the settings:

```python
# Add 'rest_framework' to INSTALLED_APPS
INSTALLED_APPS = [
    'django.contrib.admin',
    'django.contrib.auth',
    'django.contrib.contenttypes',
    'django.contrib.sessions',
    'django.contrib.messages',
    'django.contrib.staticfiles',
    'rest_framework',  # Add this
    'ats',  # Add your app
]

# Add DRF configuration
REST_FRAMEWORK = {
    'DEFAULT_PAGINATION_CLASS': 'rest_framework.pagination.PageNumberPagination',
    'PAGE_SIZE': 20,
}

# Update DATABASES for PostgreSQL
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': os.environ.get('DB_NAME', 'lti_db'),
        'USER': os.environ.get('DB_USER', 'lti_user'),
        'PASSWORD': os.environ.get('DB_PASSWORD', 'lti_password'),
        'HOST': os.environ.get('DB_HOST', 'localhost'),
        'PORT': os.environ.get('DB_PORT', '5432'),
    }
}

# Environment variable support
SECRET_KEY = os.environ.get('SECRET_KEY', 'django-insecure-change-me-in-production')
DEBUG = os.environ.get('DEBUG', 'False') == 'True'
```

### 6. Update urls.py for DRF

Add to `lti/urls.py`:

```python
from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path('admin/', admin.site.urls),
    path('api/', include('rest_framework.urls')),  # DRF browsable API
    # Add your app URLs here when ready
    # path('api/v1/', include('ats.api.urls')),
]
```

### 7. Verify Structure

```bash
# Check project structure
tree -L 3 -I '__pycache__|*.pyc|venv|.git' .

# Or use ls
ls -la
ls -la ats/
ls -la ats/domain/
ls -la ats/application/
ls -la ats/infrastructure/
ls -la ats/api/
ls -la spec/
```

### 8. Test Database Connection

```bash
# Ensure PostgreSQL is running in Docker
docker-compose up -d postgres

# Test connection (this will fail if DB doesn't exist, which is expected)
python manage.py check --database default

# Create initial migrations (if any models exist)
python manage.py makemigrations

# Run migrations
python manage.py migrate
```

### 9. Test Server Startup

```bash
# Start development server
python manage.py runserver

# Should see: "Starting development server at http://127.0.0.1:8000/"
# Press Ctrl+C to stop
```

## Complete Command Sequence

Here's the complete sequence of commands in order:

```bash
# 1. Create Django project
django-admin startproject lti .

# 2. Create app and DDD structure
python manage.py startapp ats
mkdir -p ats/domain ats/application ats/infrastructure ats/api
touch ats/domain/__init__.py ats/application/__init__.py ats/infrastructure/__init__.py ats/api/__init__.py

# 3. Create spec directory
mkdir -p spec
touch spec/ats.yaml

# 4. Create .env file
cp .env.example .env
# Edit .env and update SECRET_KEY with a secure value

# 5. Update settings.py (manual edit required - see above)

# 6. Update urls.py (manual edit required - see above)

# 7. Test setup
python manage.py check
python manage.py migrate
python manage.py runserver
```

## Verification Checklist

After running commands, verify:

- [ ] `lti/` directory exists with `settings.py`, `urls.py`, `wsgi.py`, `asgi.py`
- [ ] `manage.py` exists at project root
- [ ] `ats/` app directory exists
- [ ] `ats/domain/`, `ats/application/`, `ats/infrastructure/`, `ats/api/` directories exist
- [ ] All layer directories have `__init__.py` files
- [ ] `spec/` directory exists with `ats.yaml`
- [ ] `.env` file exists with database credentials and SECRET_KEY
- [ ] `lti/settings.py` loads environment variables using `python-dotenv`
- [ ] `lti/settings.py` includes `rest_framework` in `INSTALLED_APPS`
- [ ] `lti/settings.py` has PostgreSQL database configuration
- [ ] `lti/urls.py` includes DRF URLs
- [ ] `python manage.py runserver` starts without errors

## Notes

- The `.` in `django-admin startproject lti .` is important - it creates the project in the current directory
- Database configuration uses environment variables for security
- DRF is configured but no API endpoints are created yet (that's a separate change)
- The DDD layer structure is established but empty (domain models come in later changes)

