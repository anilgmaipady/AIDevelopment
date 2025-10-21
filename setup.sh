#!/bin/bash

# Claude + Cursor Workflow Setup Script
# This script sets up the recommended folder structure and copies templates

set -e

echo "🚀 Setting up Claude + Cursor workflow..."
echo ""

# Create directory structure
echo "📁 Creating directory structure..."
mkdir -p .cursor
mkdir -p docs/architecture/diagrams
mkdir -p docs/adr
mkdir -p docs/specs
mkdir -p docs/implementation
mkdir -p docs/api
mkdir -p docs/runbooks

# Copy templates
echo "📄 Copying templates..."
cp templates/tech_spec_template.md docs/specs/template.md
cp templates/adr_template.md docs/adr/template.md
cp templates/implementation_plan_template.md docs/implementation/template.md
cp templates/cursor_project_rules.md .cursor/project_rules.md

# Create placeholder READMEs
echo "📝 Creating placeholder READMEs..."

cat > docs/architecture/README.md << 'EOF'
# Architecture Documentation

This directory contains architecture documentation for the project.

## Contents

- **system-overview.md** - High-level system architecture
- **data-flow.md** - Data flow diagrams
- **diagrams/** - Architecture diagrams (Mermaid, PlantUML, etc.)

## Guidelines

- Keep diagrams up to date
- Use Mermaid for version-controlled diagrams
- Document major architectural changes
- Link to relevant ADRs
EOF

cat > docs/adr/README.md << 'EOF'
# Architecture Decision Records (ADRs)

This directory contains Architecture Decision Records for the project.

## What is an ADR?

An ADR documents an important architectural decision along with its context and consequences.

## Format

Use the template in `template.md` for consistency.

## Naming Convention

- `001-short-title.md`
- `002-another-decision.md`
- etc.

## Index

<!-- Update this list as you add ADRs -->
| # | Title | Status | Date |
|---|-------|--------|------|
| - | - | - | - |
EOF

cat > docs/specs/README.md << 'EOF'
# Technical Specifications

This directory contains technical specifications for features and major changes.

## What is a Tech Spec?

A tech spec documents the design and implementation approach for a feature before coding begins.

## Format

Use the template in `template.md` for consistency.

## Process

1. Create spec from template
2. Use Claude to fill it out (see workflow guide)
3. Review with team
4. Update as implementation progresses

## Index

<!-- Update this list as you add specs -->
| Feature | Status | Owner | Date |
|---------|--------|-------|------|
| - | - | - | - |
EOF

cat > docs/implementation/README.md << 'EOF'
# Implementation Plans

This directory contains detailed implementation plans for features.

## What is an Implementation Plan?

A phase-by-phase breakdown of how to implement a feature, created from a tech spec.

## Format

Use the template in `template.md` for consistency.

## Process

1. Create plan from tech spec (use Claude)
2. Execute plan using Cursor
3. Update status as you complete phases
4. Note any deviations or lessons learned

## Index

<!-- Update this list as you add plans -->
| Feature | Status | Start Date | Completion |
|---------|--------|------------|------------|
| - | - | - | - |
EOF

cat > docs/api/README.md << 'EOF'
# API Documentation

This directory contains API documentation.

## Contents

- **openapi.yaml** - OpenAPI 3.0 specification
- **endpoints.md** - Endpoint reference
- **authentication.md** - Authentication guide
- **errors.md** - Error codes and handling

## Guidelines

- Keep OpenAPI spec in sync with code
- Document all endpoints
- Include request/response examples
- Document error codes
EOF

cat > docs/runbooks/README.md << 'EOF'
# Runbooks

This directory contains operational runbooks for the team.

## Contents

- **deployment.md** - Deployment procedures
- **troubleshooting.md** - Common issues and solutions
- **monitoring.md** - Monitoring and alerting
- **rollback.md** - Rollback procedures

## Guidelines

- Keep runbooks up to date
- Test procedures regularly
- Document lessons learned from incidents
EOF

# Create a .gitignore for docs if it doesn't exist
if [ ! -f docs/.gitignore ]; then
    cat > docs/.gitignore << 'EOF'
# Ignore draft files
*-draft.md
*-wip.md

# Ignore personal notes
notes.md
scratch.md
EOF
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "📁 Created structure:"
echo "   .cursor/project_rules.md"
echo "   docs/architecture/"
echo "   docs/adr/"
echo "   docs/specs/"
echo "   docs/implementation/"
echo "   docs/api/"
echo "   docs/runbooks/"
echo ""
echo "📋 Next steps:"
echo "   1. Customize .cursor/project_rules.md for your project"
echo "   2. Set up Claude Project with your org context"
echo "   3. Read GETTING_STARTED.md"
echo "   4. Try the workflow with your first feature!"
echo ""
echo "📖 Documentation:"
echo "   - Quick Start: GETTING_STARTED.md"
echo "   - Full Guide: CLAUDE_CURSOR_WORKFLOW_GUIDE.md"
echo "   - Quick Reference: QUICK_REFERENCE.md"
echo "   - Index: INDEX.md"
echo ""
echo "🎉 Happy coding!"

