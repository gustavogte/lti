## 1. Django Project Setup
- [x] 1.1 Create Django project named `lti` using `django-admin startproject`
- [x] 1.2 Verify project structure: `lti/` directory with `settings.py`, `urls.py`, `wsgi.py`, `asgi.py`
- [x] 1.3 Update `lti/settings.py` to configure PostgreSQL connection
- [x] 1.4 Add environment variable support for database configuration

## 2. DDD App Structure
- [x] 2.1 Create Django app (e.g., `ats` or `core`) using `python manage.py startapp`
- [x] 2.2 Create `domain/` directory within the app
- [x] 2.3 Create `application/` directory within the app
- [x] 2.4 Create `infrastructure/` directory within the app
- [x] 2.5 Create `api/` directory within the app
- [x] 2.6 Add `__init__.py` files to each layer directory

## 3. Django REST Framework Integration
- [x] 3.1 Add `rest_framework` to `INSTALLED_APPS` in settings
- [x] 3.2 Configure DRF settings (pagination, authentication, etc.)
- [x] 3.3 Add DRF URLs to main `urls.py`

## 4. PostgreSQL Configuration
- [x] 4.1 Update `DATABASES` setting to use PostgreSQL
- [x] 4.2 Configure database connection using environment variables
- [x] 4.3 Ensure connection string supports Docker container access
- [x] 4.4 Test database connection

## 5. OpenSpec Spec Directory
- [x] 5.1 Create `spec/` directory at project root
- [x] 5.2 Create `spec/ats.yaml` as empty skeleton file
- [x] 5.3 Document purpose of spec directory in README or project docs

## 6. Placeholder Files
- [x] 6.1 Create `domain/__init__.py` (empty or minimal)
- [x] 6.2 Create `application/__init__.py` (empty or minimal)
- [x] 6.3 Create `infrastructure/__init__.py` (empty or minimal)
- [x] 6.4 Create `api/__init__.py` (empty or minimal)

## 7. Documentation and Commands
- [x] 7.1 Document all terminal commands needed for setup
- [x] 7.2 Verify all commands can be run manually
- [x] 7.3 Test that project can start with `python manage.py runserver`

