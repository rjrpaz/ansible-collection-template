# Reusable GitHub Actions Workflows

This directory contains reusable workflows that can be called from other repositories in your collection ecosystem.

## Available Workflows

### 1. Complete CI/CD Pipeline (`ci.yml`)

**Purpose**: Full CI/CD pipeline including linting, testing, and publishing
**Triggers**: Push, Pull Request, Manual dispatch, Workflow call

**Usage in collection repositories**:
```yaml
jobs:
  call-ci-workflow:
    uses: rjrpaz/ansible-collection-template/.github/workflows/ci.yml@main
    secrets: inherit
```

**Features**:
- Runs ansible-lint
- Tests against multiple Ansible/Python versions
- Builds and validates collection
- Publishes to Ansible Galaxy on main branch

**Required Secrets**:
- `GALAXY_API_KEY` (optional, for publishing)

### 2. Lint Only (`lint-only.yml`)

**Purpose**: Run only ansible-lint checks
**Triggers**: Manual dispatch, Workflow call

**Usage**:
```yaml
jobs:
  lint:
    uses: rjrpaz/ansible-collection-template/.github/workflows/lint-only.yml@main
```

### 3. Test Only (`test-only.yml`)

**Purpose**: Run only test suite
**Triggers**: Manual dispatch, Workflow call

**Usage**:
```yaml
jobs:
  test:
    uses: rjrpaz/ansible-collection-template/.github/workflows/test-only.yml@main
```

**Optional Inputs**:
- `ansible_versions`: JSON array of Ansible versions (default: `[">=5.0,<6.0", ">=6.0,<7.0", ">=7.0,<8.0"]`)
- `python_versions`: JSON array of Python versions (default: `["3.9", "3.10", "3.11"]`)

### 4. Release (`release.yml`)

**Purpose**: Build and publish collection for releases
**Triggers**: Manual dispatch, Workflow call

**Usage**:
```yaml
jobs:
  release:
    uses: rjrpaz/ansible-collection-template/.github/workflows/release.yml@main
    secrets: inherit
```

**Required Secrets**:
- `GALAXY_API_KEY` (required)

## Implementation in Collection Repositories

### Basic Setup

Create `.github/workflows/ci.yml` in your collection repository:

```yaml
---
name: 'CI/CD Pipeline'

on:
  pull_request:
  push:
  workflow_dispatch: {}

jobs:
  ci:
    uses: rjrpaz/ansible-collection-template/.github/workflows/ci.yml@main
    secrets: inherit
```

### Advanced Setup with Multiple Workflows

```yaml
---
name: 'CI/CD Pipeline'

on:
  pull_request:
  push:
  workflow_dispatch: {}

jobs:
  # Lint first (fast feedback)
  lint:
    uses: rjrpaz/ansible-collection-template/.github/workflows/lint-only.yml@main

  # Test in parallel after lint passes
  test:
    needs: lint
    uses: rjrpaz/ansible-collection-template/.github/workflows/test-only.yml@main

  # Publish only on main branch
  publish:
    if: github.ref == 'refs/heads/main'
    needs: [lint, test]
    uses: rjrpaz/ansible-collection-template/.github/workflows/release.yml@main
    secrets: inherit
```

### Release-Specific Workflow

Create `.github/workflows/release.yml`:

```yaml
---
name: 'Release'

on:
  release:
    types: [published]

jobs:
  publish:
    uses: rjrpaz/ansible-collection-template/.github/workflows/release.yml@main
    secrets: inherit
```

## Benefits

1. **Centralized Maintenance**: Update workflows in one place
2. **Consistency**: All collections use the same processes
3. **Version Control**: Pin to specific versions or use latest
4. **Flexibility**: Mix reusable and custom workflows as needed

## Version Pinning

For production stability, pin to specific versions:

```yaml
uses: rjrpaz/ansible-collection-template/.github/workflows/ci.yml@v1.0.0
```

Or use branch/tag references:
- `@main` - Latest development version
- `@v1` - Latest v1.x.x release
- `@v1.0.0` - Specific version

## Customization

### Override Specific Jobs

```yaml
jobs:
  # Use template for most jobs
  ci:
    uses: rjrpaz/ansible-collection-template/.github/workflows/ci.yml@main
    secrets: inherit

  # Add collection-specific job
  custom-security-scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: 'Security scan'
        run: |
          # Custom security scanning
```

### Conditional Workflows

```yaml
jobs:
  ci:
    if: github.repository != 'rjrpaz/ansible-collection-template'
    uses: rjrpaz/ansible-collection-template/.github/workflows/ci.yml@main
    secrets: inherit
```

## Troubleshooting

### Common Issues

1. **Workflow Not Found**: Ensure the workflow file exists in the template repository
2. **Permission Denied**: Use `secrets: inherit` for workflows requiring secrets
3. **Wrong Branch**: Verify the branch reference (@main, @v1.0.0, etc.)

### Testing Changes

1. Test workflow changes in the template repository first
2. Use workflow_dispatch for manual testing
3. Consider using a development branch for testing major changes