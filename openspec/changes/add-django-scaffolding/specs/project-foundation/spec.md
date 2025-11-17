## ADDED Requirements

### Requirement: Django Project Structure
The project SHALL include a Django project named `lti` with proper configuration for development and production environments.

#### Scenario: Project initialization
- **WHEN** a developer runs `django-admin startproject lti`
- **THEN** the project structure includes:
  - `lti/` directory with `settings.py`, `urls.py`, `wsgi.py`, `asgi.py`
  - `manage.py` at project root
  - Proper Python package structure

#### Scenario: Settings configuration
- **WHEN** the Django project is configured
- **THEN** `lti/settings.py` includes:
  - Database configuration for PostgreSQL
  - Environment variable support for sensitive settings
  - DRF in `INSTALLED_APPS`
  - Proper `SECRET_KEY` and `DEBUG` handling

### Requirement: Domain-Driven Design Layer Structure
The project SHALL organize code using DDD layers within Django apps: `domain/`, `application/`, `infrastructure/`, and `api/`.

#### Scenario: DDD layer directories exist
- **WHEN** a developer examines the app structure
- **THEN** they find directories:
  - `domain/` for core business logic and models
  - `application/` for use cases and application services
  - `infrastructure/` for database, external services
  - `api/` for DRF viewsets, serializers, URL routing

#### Scenario: Layer separation
- **WHEN** code is organized into layers
- **THEN** domain logic is independent of Django infrastructure
- **AND** application services orchestrate domain operations
- **AND** infrastructure implements technical concerns
- **AND** API layer handles HTTP requests/responses

### Requirement: Django REST Framework Integration
The project SHALL include Django REST Framework configured for API development.

#### Scenario: DRF is installed and configured
- **WHEN** the project is set up
- **THEN** `rest_framework` is in `INSTALLED_APPS`
- **AND** DRF settings are configured in `settings.py`
- **AND** DRF URLs are included in main `urls.py`

#### Scenario: API endpoints can be created
- **WHEN** a developer wants to create an API endpoint
- **THEN** they can use DRF viewsets and serializers
- **AND** endpoints follow REST principles

### Requirement: PostgreSQL Database Configuration
The project SHALL connect to a PostgreSQL database running in a separate Docker container.

#### Scenario: Database connection
- **WHEN** Django starts
- **THEN** it connects to PostgreSQL using configuration from environment variables
- **AND** the connection string supports Docker container access (e.g., `localhost:5432`)

#### Scenario: Database operations
- **WHEN** migrations are run
- **THEN** they execute against the PostgreSQL database
- **AND** the connection is stable and tested

### Requirement: OpenSpec Specification Directory
The project SHALL include a `spec/` directory at the project root for OpenSpec specification files.

#### Scenario: Spec directory exists
- **WHEN** a developer looks for specification files
- **THEN** they find `spec/` directory at project root
- **AND** it contains `ats.yaml` (or equivalent) as a skeleton file

#### Scenario: Spec files are organized
- **WHEN** OpenSpec specifications are created
- **THEN** they can be placed in the `spec/` directory
- **AND** they are separate from `openspec/` workflow directory

### Requirement: Layer Placeholder Files
The project SHALL include `__init__.py` files in each DDD layer directory to establish Python package structure.

#### Scenario: Domain layer package
- **WHEN** a developer imports from domain layer
- **THEN** `domain/__init__.py` exists and allows imports

#### Scenario: Application layer package
- **WHEN** a developer imports from application layer
- **THEN** `application/__init__.py` exists and allows imports

#### Scenario: Infrastructure layer package
- **WHEN** a developer imports from infrastructure layer
- **THEN** `infrastructure/__init__.py` exists and allows imports

#### Scenario: API layer package
- **WHEN** a developer imports from API layer
- **THEN** `api/__init__.py` exists and allows imports

### Requirement: Setup Documentation and Commands
The project SHALL provide all terminal commands needed to generate the Django project structure manually.

#### Scenario: Manual setup
- **WHEN** a developer follows the documented commands
- **THEN** they can recreate the entire Django project structure
- **AND** all commands are executable and tested

#### Scenario: Project starts successfully
- **WHEN** setup is complete
- **THEN** `python manage.py runserver` starts the development server
- **AND** no errors occur during startup

