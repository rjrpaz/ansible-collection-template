# Template Usage Guide

This document explains how to use this template to create new Ansible collections.

## Quick Start

1. **Copy the template:**
   ```bash
   cp -r ansible-collection-template my-new-collection
   cd my-new-collection
   ```

2. **Replace placeholders:**
   Use find and replace to update all placeholder values:

   ```bash
   # Replace namespace
   find . -type f -name "*.yml" -o -name "*.yaml" -o -name "*.md" | xargs sed -i 's/NAMESPACE_NAME/mycompany/g'

   # Replace collection name
   find . -type f -name "*.yml" -o -name "*.yaml" -o -name "*.md" | xargs sed -i 's/COLLECTION_NAME/infrastructure/g'

   # Replace role name
   find . -type f -name "*.yml" -o -name "*.yaml" -o -name "*.md" | xargs sed -i 's/ROLE_NAME/webserver/g'

   # Replace author
   find . -type f -name "*.yml" -o -name "*.yaml" -o -name "*.md" | xargs sed -i 's/AUTHOR_NAME/John Doe/g'

   # Replace GitHub username
   find . -type f -name "*.yml" -o -name "*.yaml" -o -name "*.md" | xargs sed -i 's/GITHUB_USERNAME/johndoe/g'

   # Replace repository name
   find . -type f -name "*.yml" -o -name "*.yaml" -o -name "*.md" | xargs sed -i 's/REPOSITORY_NAME/ansible-collection-infrastructure/g'
   ```

3. **Rename role directory:**
   ```bash
   mv roles/ROLE_NAME roles/webserver
   ```

4. **Initialize git repository:**
   ```bash
   git init
   git add .
   git commit -m "Initial commit from template"
   ```

## Placeholder Reference

### Required Replacements

| Placeholder | Description | Example |
|-------------|-------------|---------|
| `NAMESPACE_NAME` | Your namespace/organization | `mycompany` |
| `COLLECTION_NAME` | Collection name | `infrastructure` |
| `ROLE_NAME` | Primary role name | `webserver` |
| `AUTHOR_NAME` | Your name | `John Doe` |
| `GITHUB_USERNAME` | GitHub username | `johndoe` |
| `REPOSITORY_NAME` | Repository name | `ansible-collection-infrastructure` |
| `COLLECTION_DESCRIPTION` | Brief collection description | `Infrastructure automation collection` |
| `ROLE_DESCRIPTION` | Brief role description | `Apache web server configuration` |
| `APPLICATION_NAME` | Application being managed | `Apache` |
| `COMPANY_NAME` | Company name | `My Company Inc` |
| `GITHUB_URL` | Your GitHub profile URL | `https://github.com/johndoe` |
| `PLAYBOOK_DESCRIPTION` | Example playbook description | `Configure web servers` |
| `TARGET_HOSTS` | Example target hosts | `webservers` |
| `PACKAGE_NAME` | Example package name | `apache2` |
| `SERVICE_NAME` | Example service name | `apache2` |

### Optional Replacements

| Placeholder | Description | Default Value |
|-------------|-------------|---------------|
| `APPLICATION_NAME` | Application name | Same as `ROLE_NAME` |
| `TARGET_HOSTS` | Default target hosts | `servers` |
| `PLAYBOOK_DESCRIPTION` | Playbook description | Generic description |

## Directory Structure After Setup

```
my-collection/
├── .github/workflows/
│   └── ci.yml                    # CI/CD pipeline
├── docs/
│   └── TEMPLATE_USAGE.md        # This file
├── meta/
│   └── runtime.yml              # Collection metadata
├── plugins/                     # Custom plugins directory
├── roles/
│   └── webserver/              # Your role
│       ├── defaults/main.yml
│       ├── handlers/main.yml
│       ├── meta/main.yml
│       ├── tasks/main.yml
│       └── templates/
├── tests/
│   ├── inventory
│   └── test.yml
├── .ansible-lint
├── .gitignore
├── ansible.cfg
├── CHANGELOG.md
├── Dockerfile
├── galaxy.yml
├── Makefile
└── README.md
```

## Development Workflow

1. **Setup development environment:**
   ```bash
   make build-image
   ```

2. **Develop your role:**
   - Edit `roles/webserver/tasks/main.yml`
   - Update `roles/webserver/defaults/main.yml`
   - Add handlers in `roles/webserver/handlers/main.yml`
   - Create templates in `roles/webserver/templates/`

3. **Test your changes:**
   ```bash
   make lint          # Run ansible-lint
   make test          # Test syntax
   make collection-test # Full collection test
   ```

4. **Update documentation:**
   - Update `README.md` with your role's documentation
   - Update `CHANGELOG.md` with changes
   - Update `galaxy.yml` tags and description

5. **Commit and push:**
   ```bash
   git add .
   git commit -m "Add: webserver role implementation"
   git push origin main
   ```

## Best Practices Included

### Variable Naming
- ✅ All variables use `ROLE_NAME_` prefix (ansible-lint compliant)
- ✅ All register variables use `ROLE_NAME_` prefix
- ✅ All set_fact variables use `ROLE_NAME_` prefix

### Documentation
- ✅ Comprehensive README with examples
- ✅ CHANGELOG following keep-a-changelog format
- ✅ Role variables documented
- ✅ Development workflow documented

### Testing
- ✅ GitHub Actions CI/CD pipeline
- ✅ Multi-version Ansible testing
- ✅ Docker-based development environment
- ✅ Make targets for common tasks

### Code Quality
- ✅ ansible-lint production profile compliance
- ✅ FQCN usage throughout
- ✅ Proper error handling
- ✅ Platform compatibility checks

## GitHub Setup

1. **Create repository on GitHub**
2. **Add secrets:**
   - `GALAXY_API_KEY`: Your Ansible Galaxy API key
3. **Enable GitHub Actions**
4. **Protect main branch**
5. **Push your code**

## Publishing to Galaxy

The template includes automated publishing:
- Pushes to `main` branch trigger Galaxy publishing
- All tests must pass before publishing
- Requires `GALAXY_API_KEY` secret in GitHub

Manual publishing:
```bash
make collection-build
ansible-galaxy collection publish *.tar.gz --api-key YOUR_API_KEY
```

## Next Steps

1. Remove this template documentation: `rm docs/TEMPLATE_USAGE.md`
2. Implement your role's actual functionality
3. Add comprehensive tests
4. Update documentation
5. Tag your first release: `git tag v1.0.0`
6. Push and publish: `git push --tags`

## Support

If you encounter issues with this template, please check:
- All placeholders have been replaced
- GitHub secrets are configured correctly
- Docker is installed and running
- Make utility is available