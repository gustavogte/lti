# project-setup Specification

## Purpose
TBD - created by archiving change add-initial-scaffolding. Update Purpose after archive.
## Requirements
### Requirement: Project Documentation
The project SHALL include comprehensive documentation at the root level that explains the project purpose, architecture, and setup procedures.

#### Scenario: Developer reads README
- **WHEN** a developer opens the project root
- **THEN** they find README.md with:
  - Project description (LTI as Talent Tracking System / ATS)
  - Tech stack overview (Django + DRF + PostgreSQL + OpenSpec + DDD + TDD)
  - High-level architecture explanation
  - Setup instructions for Dockerized PostgreSQL, migrations, and dev server
  - OpenSpec usage guidelines

### Requirement: Development Environment Configuration
The project SHALL provide VS Code workspace configuration optimized for Django + Python development.

#### Scenario: Developer opens workspace
- **WHEN** a developer opens lti.code-workspace
- **THEN** the workspace is configured for:
  - Python as primary language
  - Django development support
  - pytest testing framework

### Requirement: Version Control Configuration
The project SHALL include a .gitignore file that excludes common Python, Django, and development artifacts.

#### Scenario: Git operations
- **WHEN** developers perform git operations
- **THEN** the following are excluded:
  - Python cache files (__pycache__, *.pyc)
  - Virtual environments (venv, env, .venv)
  - Environment files (.env)
  - Django-specific files (db.sqlite3, *.log)
  - IDE workspace files as appropriate

### Requirement: Project License
The project SHALL include a LICENSE.md file with standard open-source license terms.

#### Scenario: License review
- **WHEN** someone reviews project licensing
- **THEN** they find LICENSE.md with:
  - MIT license (or equivalent standard license)
  - Copyright year 2025
  - Author/copyright holder: GGL-Dev

### Requirement: Version Tracking
The project SHALL maintain a VERSION file at the root for semantic versioning.

#### Scenario: Version check
- **WHEN** someone checks the project version
- **THEN** they find VERSION file with initial value 0.0.0.0

