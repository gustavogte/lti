# Change: Add Django Project Scaffolding

## Why
The LTI project needs a properly structured Django project with Domain-Driven Design (DDD) architecture to support the Talent Tracking System. This scaffolding establishes the foundation for all future development, ensuring clean separation of concerns between domain logic, application services, infrastructure, and API layers. Without this structure, the project cannot begin implementing the core ATS capabilities.

## What Changes
- Create Django project named `lti` with proper configuration
- Establish DDD-aligned app structure with `domain/`, `application/`, `infrastructure/`, and `api/` layers
- Integrate Django REST Framework (DRF) for API development
- Configure PostgreSQL database connection via Docker container
- Create `spec/` directory for OpenSpec specification files
- Add placeholder files to establish the layer structure
- Include all terminal commands needed for manual setup

## Impact
- Affected specs: New capability `project-foundation`
- Affected code: New Django project structure, settings, and configuration files
- No breaking changes - this is initial project setup
- Establishes architectural foundation for all future development

