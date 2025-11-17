# LTI - Long-Term Intelligence Talent Tracking System

## Overview

LTI (Long-Term Intelligence) is a Talent Tracking System (ATS) focused on managing candidates, job openings, applications, interviews, recruiters, and organizations. The system enables companies to streamline recruitment workflows using a structured domain model, automated processes, and a clean API specification handled through OpenSpec.

This is an internal enterprise application aimed at supporting HR processes, reporting, and data-driven decision-making in talent acquisition and management.

## Tech Stack

- **Primary Language**: Python
- **Web Framework**: Django
- **API Layer**: Django REST Framework (DRF)
- **Database**: PostgreSQL (running in isolated Docker container)
- **Specification System**: OpenSpec (single source of truth for domain models and API contracts)
- **Architecture Approach**: Domain-Driven Design (DDD)
- **UI Layer**: Django Templates (no React, no TypeScript)

## Project Goals

- Streamline recruitment workflows through structured domain models
- Provide automated processes for talent acquisition
- Maintain clean API specifications via OpenSpec
- Support HR processes, reporting, and data-driven decision-making

## High-Level Architecture

### Domain-Driven Design (DDD)

The project follows Domain-Driven Design principles with a layered architecture:

- **Domain Layer**: Core business logic and models
- **Application Layer**: Use cases and application services
- **Infrastructure Layer**: Database, external services
- **Presentation Layer**: DRF viewsets, serializers, Django templates

### Core Domain Entities

- **Candidates**: People applying for job opportunities
- **Jobs**: Open positions within an organization
- **Applications**: A candidate's submission to a job opening
- **Interviews**: Stages in the hiring pipeline, with schedules and interviewer assignments
- **Recruiters**: Staff responsible for managing the hiring workflow
- **Organizations / Companies**: Employers managing their hiring processes

### Core Domain Flows

- Candidate sourcing
- Job posting
- Application tracking through multiple stages
- Interview scheduling and evaluation
- Talent pipeline reporting

## Setup Instructions

### Prerequisites

- Python 3.11+ (recommended)
- Docker and Docker Compose
- Git

### Initial Setup

1. **Clone the repository** (if not already done):
   ```bash
   git clone <repository-url>
   cd LTI
   ```

2. **Create a virtual environment**:
   ```bash
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\Scripts\activate
   ```

3. **Install dependencies**:
   ```bash
   pip install -r requirements.txt
   ```

4. **Start PostgreSQL in Docker**:
   ```bash
   docker-compose up -d postgres
   ```
   
   This will start a PostgreSQL container with the database ready for development.

5. **Configure environment variables**:
   Create a `.env` file in the project root with your database configuration:
   ```env
   DATABASE_URL=postgresql://lti_user:lti_password@localhost:5432/lti_db
   SECRET_KEY=your-secret-key-here
   DEBUG=True
   ```

6. **Run database migrations**:
   ```bash
   python manage.py migrate
   ```

7. **Create a superuser** (optional, for admin access):
   ```bash
   python manage.py createsuperuser
   ```

8. **Run the Django development server**:
   ```bash
   python manage.py runserver
   ```

   The application will be available at `http://localhost:8000`

### Running Tests

The project follows a TDD-first approach using `pytest`:

```bash
# Run all tests
pytest

# Run with coverage
pytest --cov

# Run specific test file
pytest tests/path/to/test_file.py
```

## OpenSpec Usage

### Overview

OpenSpec serves as the **single source of truth** for all domain models and API contracts in this project. All domain models and API definitions must be expressed in OpenSpec before implementation in Django.

### Workflow

1. **Define specifications first**: All new features, domain models, and API endpoints must be defined in OpenSpec before any Django code is written.

2. **Specification location**: Specifications are located in `openspec/specs/` directory, organized by capability.

3. **Change proposals**: When adding or modifying features, create a change proposal in `openspec/changes/` following the OpenSpec workflow.

4. **Implementation alignment**: Django code (models, serializers, endpoints, tests) must strictly follow OpenSpec specifications.

### Key Principles

- **Spec-first development**: Write OpenSpec requirements before implementing Django code
- **TDD alignment**: Write tests that validate OpenSpec requirements
- **Single source of truth**: OpenSpec defines what the system does; Django implements it

### OpenSpec Commands

```bash
# List active changes
openspec list

# List all specifications
openspec list --specs

# Show a specific change or spec
openspec show <change-id>
openspec show <spec-id> --type spec

# Validate a change
openspec validate <change-id> --strict
```

For more details on OpenSpec usage, see `openspec/AGENTS.md`.

## Development Guidelines

### Code Style

- Use `black` for Python formatting
- Use `ruff` for linting and static analysis
- Follow Django's recommended project layout plus domain-based app organization
- Use type hints everywhere (`typing` / `pydantic` for schema definitions)

### Testing

- **TDD-first**: Write tests BEFORE implementing models, serializers, or endpoints
- Use `pytest` as the primary testing framework
- Use `pytest-django` for database integration tests
- All API endpoints must have tests aligned with OpenSpec requirements

### Git Workflow

- Main branch for production-ready code
- Feature branches: `feature/description` for new capabilities
- Commit messages follow Conventional Commits format
- All changes must align with OpenSpec specifications
- PR reviews required before merging

## Project Structure

```
LTI/
├── openspec/              # OpenSpec specifications and changes
│   ├── specs/            # Current specifications (what IS built)
│   ├── changes/          # Proposed changes (what SHOULD change)
│   └── project.md        # Project context and conventions
├── spec/                  # OpenSpec specification files (YAML/OpenAPI)
│   └── ats.yaml         # ATS domain specifications
├── lti/                   # Django project configuration
│   ├── settings.py      # Django settings
│   ├── urls.py          # URL routing
│   └── ...
├── ats/                   # ATS Django app with DDD structure
│   ├── domain/          # Domain layer: core business logic and models
│   ├── application/     # Application layer: use cases and services
│   ├── infrastructure/  # Infrastructure layer: database, external services
│   └── api/             # API layer: DRF viewsets, serializers
├── manage.py             # Django management script
├── requirements.txt      # Python dependencies
├── docker-compose.yml    # Docker configuration for PostgreSQL
└── README.md             # This file
```

### Spec Directory

The `spec/` directory at the project root contains OpenSpec specification files (e.g., `ats.yaml`). This directory is separate from `openspec/` which contains the OpenSpec workflow files (change proposals, specs, etc.). The `spec/` directory is intended for OpenAPI/YAML specification files that define API contracts and domain models.

## License

See [LICENSE.md](LICENSE.md) for license information.

## Version

Current version: See [VERSION](VERSION) file.

