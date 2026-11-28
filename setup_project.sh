#!/usr/bin/env bash
set -euo pipefail

echo "Creating NEXUS AI project structure..."

# 1. Create directories
dirs=(
  ".github/workflows"
  "docker"
  "src/nexus/api/routes"
  "src/nexus/core"
  "src/nexus/db"
  "src/nexus/schemas"
  "src/nexus/services"
  "src/nexus/ingestion"
  "src/nexus/rag"
  "src/nexus/agents/nodes"
  "src/nexus/agents/tools"
  "src/nexus/agents/prompts"
  "src/nexus/analysis"
  "src/nexus/ml"
  "src/nexus/providers"
  "src/nexus/workers"
  "frontend/views"
  "frontend/components"
  "training"
  "evaluation"
  "tests/unit"
  "tests/integration"
  "tests/api"
  "tests/security"
  "tests/e2e"
  "migrations/versions"
  "data"
  "docs"
)

for d in "${dirs[@]}"; do
  mkdir -p "$d"
done

# 2. Create empty files list
empty_files=(
  ".github/workflows/ci.yml"
  "docker/api.Dockerfile"
  "docker/worker.Dockerfile"
  "docker/frontend.Dockerfile"
  "src/nexus/api/__init__.py"
  "src/nexus/api/main.py"
  "src/nexus/api/dependencies.py"
  "src/nexus/api/routes/__init__.py"
  "src/nexus/api/routes/auth.py"
  "src/nexus/api/routes/documents.py"
  "src/nexus/api/routes/scrape.py"
  "src/nexus/api/routes/chat.py"
  "src/nexus/api/routes/tasks.py"
  "src/nexus/api/routes/reports.py"
  "src/nexus/api/routes/health.py"
  "src/nexus/core/__init__.py"
  "src/nexus/core/config.py"
  "src/nexus/core/security.py"
  "src/nexus/core/logging.py"
  "src/nexus/core/errors.py"
  "src/nexus/db/__init__.py"
  "src/nexus/db/session.py"
  "src/nexus/db/models.py"
  "src/nexus/db/repositories.py"
  "src/nexus/schemas/__init__.py"
  "src/nexus/services/__init__.py"
  "src/nexus/services/auth.py"
  "src/nexus/services/email.py"
  "src/nexus/services/documents.py"
  "src/nexus/services/chat.py"
  "src/nexus/services/tasks.py"
  "src/nexus/services/reports.py"
  "src/nexus/ingestion/__init__.py"
  "src/nexus/rag/__init__.py"
  "src/nexus/agents/__init__.py"
  "src/nexus/agents/graph.py"
  "src/nexus/agents/state.py"
  "src/nexus/agents/nodes/__init__.py"
  "src/nexus/agents/tools/__init__.py"
  "src/nexus/agents/prompts/__init__.py"
  "src/nexus/analysis/__init__.py"
  "src/nexus/ml/__init__.py"
  "src/nexus/providers/__init__.py"
  "src/nexus/workers/__init__.py"
  "frontend/app.py"
  "frontend/api_client.py"
  "frontend/views/__init__.py"
  "frontend/components/__init__.py"
  "tests/__init__.py"
  "migrations/env.py"
  "migrations/script.py.mako"
  "docker-compose.yml"
  "alembic.ini"
  "README.md"
)

for f in "${empty_files[@]}"; do
  touch "$f"
done

# 3. Populate starter files
cat <<'EOF' > src/nexus/__init__.py
"""NEXUS AI package."""

__version__ = "0.1.0"
EOF

cat <<'EOF' > .gitignore
# Python / Conda / Virtual environments
__pycache__/
*.py[cod]
*$py.class
*.egg-info/
dist/
build/
.pytest_cache/
.ruff_cache/
.coverage
htmlcov/

# Environment & secrets
.env
.env.*
!.env.example

# Local runtime data & artifacts
data/
artifacts/
*.log
*.sqlite*

# Editors & OS
.vscode/
.idea/
.DS_Store
EOF

cat <<'EOF' > .env.example
# Application
APP_ENV=development
LOG_LEVEL=INFO
SECRET_KEY=change-me-in-production
LOCAL_ONLY_MODE=false

# PostgreSQL
POSTGRES_HOST=localhost
POSTGRES_PORT=5432
POSTGRES_DB=nexus_ai
POSTGRES_USER=nexus
POSTGRES_PASSWORD=nexus_password

# Qdrant
QDRANT_HOST=localhost
QDRANT_PORT=6333

# Redis & Celery
REDIS_URL=redis://localhost:6379/0
CELERY_BROKER_URL=redis://localhost:6379/1
CELERY_RESULT_BACKEND=redis://localhost:6379/2

# Email (Mailpit in local dev)
SMTP_HOST=localhost
SMTP_PORT=1025
EMAIL_FROM=noreply@nexus-ai.local

# LLM Providers
OPENAI_API_KEY=
GEMINI_API_KEY=
OLLAMA_BASE_URL=http://localhost:11434
EOF

cat <<'EOF' > pyproject.toml
[build-system]
requires = ["setuptools>=68.0", "wheel"]
build-backend = "setuptools.build_meta"

[project]
name = "nexus-ai"
version = "0.1.0"
description = "NEXUS AI — Multi-Agentic Research and Knowledge Management Platform"
requires-python = ">=3.11"
dependencies = [
    "fastapi>=0.115.0",
    "uvicorn[standard]>=0.30.0",
    "pydantic>=2.7.0",
    "pydantic-settings>=2.3.0",
]

[project.optional-dependencies]
dev = [
    "pytest>=8.2.0",
    "pytest-cov>=5.0.0",
    "httpx>=0.27.0",
    "ruff>=0.5.0",
]

[tool.setuptools.packages.find]
where = ["src"]

[tool.pytest.ini_options]
testpaths = ["tests"]
addopts = "-v"

[tool.ruff]
line-length = 100
target-version = "py312"
EOF

echo "Done! Structure created successfully."