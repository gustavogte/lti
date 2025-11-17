## Context
The LTI project requires a Django foundation that supports Domain-Driven Design principles. The architecture must separate domain logic from infrastructure concerns, enable clean API development via DRF, and support PostgreSQL database operations. This scaffolding establishes the structural foundation before any domain models or business logic are implemented.

## Goals / Non-Goals

### Goals
- Establish Django project with proper DDD layer separation
- Enable DRF for RESTful API development
- Configure PostgreSQL connection via Docker
- Create clear directory structure for domain, application, infrastructure, and API layers
- Provide OpenSpec spec directory for specification files
- Ensure all setup can be done via documented terminal commands

### Non-Goals
- Implementing actual domain models (separate change)
- Creating API endpoints (separate change)
- Setting up authentication/authorization (separate change)
- Creating database migrations (will be done when models are added)

## Decisions

### Decision: DDD Layer Structure Within Django App
**What**: Organize code within a Django app using DDD layers: `domain/`, `application/`, `infrastructure/`, `api/`

**Why**: 
- Aligns with project conventions requiring DDD architecture
- Separates domain logic from infrastructure concerns
- Enables clean testing of domain models independent of Django
- Supports future growth with clear boundaries

**Alternatives considered**:
- Separate Django apps per layer: Rejected - too fragmented, harder to maintain domain cohesion
- Flat structure: Rejected - doesn't support DDD principles required by project
- Django's default app structure: Rejected - doesn't separate domain from infrastructure

### Decision: Single App for Initial Scaffolding
**What**: Create one Django app (e.g., `ats` or `core`) with DDD layers inside

**Why**:
- Provides structure without premature domain splitting
- Allows future apps to follow the same pattern
- Keeps initial setup simple and focused

**Alternatives considered**:
- Multiple apps from start: Rejected - no domain models yet, premature optimization
- No app, just project: Rejected - Django requires at least one app for proper structure

### Decision: Spec Directory at Project Root
**What**: Create `spec/` directory at project root (separate from `openspec/`)

**Why**:
- OpenSpec uses `openspec/` for change proposals and specs
- `spec/` can hold OpenAPI/YAML specification files if needed
- Clear separation between OpenSpec workflow and API specification files

**Alternatives considered**:
- Put in `openspec/`: Rejected - OpenSpec has its own structure for specs
- Put in app directory: Rejected - specs are project-level, not app-specific

## Risks / Trade-offs

### Risk: Over-engineering Initial Structure
**Mitigation**: Keep placeholder files minimal, only establish structure. Actual implementation comes in later changes.

### Risk: DDD Layers May Feel Redundant Initially
**Mitigation**: This is expected. The value becomes clear as domain models and business logic are added. The structure enables proper separation from the start.

### Trade-off: More Directories vs. Clear Separation
**Decision**: Accept more directories for the benefit of clear architectural boundaries that support DDD principles.

## Migration Plan
N/A - This is initial setup, no migration needed.

## Open Questions
- Should the initial app be named `ats`, `core`, or something else? (Decision: Use `ats` as it aligns with domain)
- Should we include pytest configuration in this change? (Decision: Include basic pytest-django setup)

