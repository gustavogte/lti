# Project Context

## Purpose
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

## Project Conventions

### Code Style
- Use `black` as the Python formatter
- Use `ruff` for linting and static analysis
- Follow Django's recommended project layout plus domain-based app organization
- Use type hints everywhere (`typing` / `pydantic` for schema definitions in OpenSpec where applicable)
- Follow DDD conventions:
  - Domain models inside each app
  - Application services separated from views
  - Infrastructure concerns separated from domain logic

### Architecture Patterns
- **Domain-Driven Design (DDD)**: Core domain logic separated from infrastructure
- **RESTful API**: All endpoints follow REST principles via Django REST Framework
- **Layered Architecture**:
  - Domain layer: Core business logic and models
  - Application layer: Use cases and application services
  - Infrastructure layer: Database, external services
  - Presentation layer: DRF viewsets, serializers, Django templates
- **OpenSpec as Single Source of Truth**: All domain models and API contracts must be defined in OpenSpec first, then implemented in Django

### Testing Strategy
- **TDD-first approach**: Write tests BEFORE implementing models, serializers, or endpoints
- Use `pytest` as the primary testing framework
- Use `pytest-django` for database integration tests
- For each API endpoint defined in OpenSpec:
  - Create request/response tests aligned with the spec
  - Validate schema compatibility
- **Unit tests** for:
  - Domain models and aggregates
  - Application services / use cases
  - Serializers and validation rules
- **Integration tests** for:
  - DRF viewsets / routers
  - Database operations with PostgreSQL in Docker

### Git Workflow
- Main branch for production-ready code
- Feature branches: `feature/description` for new capabilities
- Commit messages follow Conventional Commits format
- All changes must align with OpenSpec specifications
- PR reviews required before merging

## Domain Context
LTI is a Talent Tracking System (ATS). The domain includes:

- **Candidates**: People applying for job opportunities
- **Jobs**: Open positions within an organization
- **Applications**: A candidate's submission to a job opening
- **Interviews**: Stages in the hiring pipeline, with schedules and interviewer assignments
- **Recruiters**: Staff responsible for managing the hiring workflow
- **Organizations / Companies**: Employers managing their hiring processes

**Core domain flows include:**
- Candidate sourcing
- Job posting
- Application tracking through multiple stages
- Interview scheduling and evaluation
- Talent pipeline reporting

**Critical Principle**: All domain models and API definitions must be expressed in OpenSpec and kept as the single source of truth. Django code (models, serializers, endpoints, tests) must remain fully aligned with the specification.

## Important Constraints
- **OpenSpec as Single Source of Truth**: All API contracts and domain models must be defined in OpenSpec before implementation
- **Django-OpenSpec Alignment**: Django code must strictly follow OpenSpec specifications
- **PostgreSQL in Docker**: Database runs in isolated Docker container for development and testing
- **TDD Required**: Tests must be written before implementation
- **DDD Structure**: Domain logic must be separated from infrastructure concerns
- **No Frontend Framework**: Use Django Templates only (no React, TypeScript, or SPA frameworks)

## External Dependencies
- **Database**: PostgreSQL running in Docker container
- **OpenSpec**: Specification system for domain models and API contracts
- **Django Ecosystem**: Django, Django REST Framework, and related packages
