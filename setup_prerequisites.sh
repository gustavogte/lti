#!/bin/bash
# Prerequisites Setup Script for LTI Django Project

set -e  # Exit on error

echo "=== LTI Project Prerequisites Setup ==="
echo ""

# Check Python version
echo "1. Checking Python version..."
PYTHON_VERSION=$(python3 --version | cut -d' ' -f2 | cut -d'.' -f1,2)
REQUIRED_VERSION="3.11"

if [ "$(printf '%s\n' "$REQUIRED_VERSION" "$PYTHON_VERSION" | sort -V | head -n1)" != "$REQUIRED_VERSION" ]; then
    echo "   ❌ Python $PYTHON_VERSION found, but $REQUIRED_VERSION+ is required"
    exit 1
else
    echo "   ✅ Python $PYTHON_VERSION is installed"
fi

# Create virtual environment if it doesn't exist
echo ""
echo "2. Setting up virtual environment..."
if [ -d "venv" ]; then
    echo "   ✅ Virtual environment directory 'venv' already exists"
else
    echo "   Creating virtual environment..."
    python3 -m venv venv
    echo "   ✅ Virtual environment created"
fi

# Activate virtual environment
echo ""
echo "3. Activating virtual environment..."
source venv/bin/activate
echo "   ✅ Virtual environment activated: $VIRTUAL_ENV"

# Upgrade pip
echo ""
echo "4. Upgrading pip..."
pip install --upgrade pip > /dev/null 2>&1
echo "   ✅ pip upgraded"

# Create requirements.txt if it doesn't exist
echo ""
echo "5. Creating requirements.txt..."
if [ -f "requirements.txt" ]; then
    echo "   ✅ requirements.txt already exists"
else
    cat > requirements.txt << 'EOF'
# Django and DRF
Django>=5.0,<6.0
djangorestframework>=3.14.0,<4.0

# Database
psycopg2-binary>=2.9.0

# Environment variables
python-dotenv>=1.0.0

# Testing
pytest>=7.4.0
pytest-django>=4.7.0
pytest-cov>=4.1.0

# Code quality
black>=23.0.0
ruff>=0.1.0
EOF
    echo "   ✅ requirements.txt created"
fi

# Install dependencies
echo ""
echo "6. Installing dependencies from requirements.txt..."
pip install -r requirements.txt > /dev/null 2>&1
echo "   ✅ Dependencies installed"

# Verify Django installation
echo ""
echo "7. Verifying Django installation..."
DJANGO_VERSION=$(python -c "import django; print(django.__version__)" 2>/dev/null)
echo "   ✅ Django $DJANGO_VERSION is installed"

# Verify DRF installation
echo ""
echo "8. Verifying Django REST Framework installation..."
python -c "import rest_framework; print('   ✅ Django REST Framework is installed')" 2>/dev/null

# Check Docker
echo ""
echo "9. Checking Docker..."
if command -v docker &> /dev/null; then
    DOCKER_VERSION=$(docker --version | cut -d' ' -f3 | tr -d ',')
    echo "   ✅ Docker $DOCKER_VERSION is installed"
    
    # Check if Docker daemon is running
    if docker info > /dev/null 2>&1; then
        echo "   ✅ Docker daemon is running"
    else
        echo "   ⚠️  Docker daemon is NOT running"
        echo "      Please start Docker Desktop or the Docker daemon"
    fi
else
    echo "   ❌ Docker is not installed"
    echo "      Please install Docker Desktop from https://www.docker.com/products/docker-desktop"
fi

# Check/create docker-compose.yml
echo ""
echo "10. Checking docker-compose.yml..."
if [ -f "docker-compose.yml" ] || [ -f "docker-compose.yaml" ]; then
    echo "   ✅ Docker Compose file exists"
else
    echo "   Creating docker-compose.yml for PostgreSQL..."
    cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  postgres:
    image: postgres:15-alpine
    container_name: lti_postgres
    environment:
      POSTGRES_DB: lti_db
      POSTGRES_USER: lti_user
      POSTGRES_PASSWORD: lti_password
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U lti_user"]
      interval: 10s
      timeout: 5s
      retries: 5

volumes:
  postgres_data:
EOF
    echo "   ✅ docker-compose.yml created"
fi

# Create .env file from template
echo ""
echo "11. Setting up .env file..."
if [ -f ".env" ]; then
    echo "   ✅ .env file already exists"
else
    if [ -f ".env.example" ]; then
        cp .env.example .env
        echo "   ✅ .env file created from .env.example"
    else
        # Create .env.example if it doesn't exist
        cat > .env.example << 'EOF'
# Django Settings
SECRET_KEY=your-secret-key-change-this-in-production
DEBUG=True

# PostgreSQL Database Configuration
# These values should match your docker-compose.yml settings
DB_NAME=lti_db
DB_USER=lti_user
DB_PASSWORD=lti_password
DB_HOST=localhost
DB_PORT=5432

# Alternative: You can also use DATABASE_URL format
# DATABASE_URL=postgresql://lti_user:lti_password@localhost:5432/lti_db
EOF
        cp .env.example .env
        echo "   ✅ .env.example created"
        echo "   ✅ .env file created from template"
        echo ""
        echo "   ⚠️  IMPORTANT: Please edit .env and change SECRET_KEY to a secure random value"
        echo "      You can generate one with: python -c 'from django.core.management.utils import get_random_secret_key; print(get_random_secret_key())'"
    fi
fi

echo ""
echo "=== Setup Complete ==="
echo ""
echo "Next steps:"
echo "1. If Docker daemon is not running, start it now"
echo "2. Review and update .env file with your settings (especially SECRET_KEY)"
echo "3. Start PostgreSQL: docker-compose up -d postgres"
echo "4. Continue with Django project setup from SETUP_COMMANDS.md"
echo ""
echo "To activate the virtual environment in the future, run:"
echo "   source venv/bin/activate"

