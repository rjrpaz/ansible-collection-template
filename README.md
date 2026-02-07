# Ansible Collection - NAMESPACE_NAME.COLLECTION_NAME

COLLECTION_DESCRIPTION

## Included content

### Roles

- **ROLE_NAME**: ROLE_DESCRIPTION

## Installing this collection

You can install the NAMESPACE_NAME.COLLECTION_NAME collection with the Ansible Galaxy CLI:

```bash
ansible-galaxy collection install NAMESPACE_NAME.COLLECTION_NAME
```

## Using this collection

### Basic Usage

Use the fully qualified collection name (FQCN) as recommended:

```yaml
---
- name: PLAYBOOK_DESCRIPTION
  hosts: TARGET_HOSTS
  become: true
  tasks:
    - name: Include ROLE_NAME role
      ansible.builtin.include_role:
        name: NAMESPACE_NAME.COLLECTION_NAME.ROLE_NAME
      vars:
        ROLE_NAME_variable: "value"
```

### Example Playbook

```yaml
---
- name: Deploy APPLICATION_NAME
  hosts: servers
  become: true
  vars:
    ROLE_NAME_enabled: true
    ROLE_NAME_port: 8080

  tasks:
    - name: Deploy APPLICATION_NAME
      ansible.builtin.include_role:
        name: NAMESPACE_NAME.COLLECTION_NAME.ROLE_NAME
```

## Requirements

- Ansible 5.0+ or ansible-core 2.15+
- Supported platforms: RHEL/CentOS/Rocky Linux 8+, Ubuntu 20.04+, Debian 11+

## Role Variables

Available variables are listed below, along with default values (see `roles/ROLE_NAME/defaults/main.yml`):

```yaml
# Enable/disable the service
ROLE_NAME_enabled: true

# Service configuration
ROLE_NAME_service_name: ROLE_NAME
ROLE_NAME_port: 8080

# Package management
ROLE_NAME_package_name: ROLE_NAME
ROLE_NAME_package_state: present

# User/Group configuration
ROLE_NAME_user: ROLE_NAME
ROLE_NAME_group: ROLE_NAME

# Directory paths
ROLE_NAME_config_dir: /etc/ROLE_NAME
ROLE_NAME_data_dir: /var/lib/ROLE_NAME
ROLE_NAME_log_dir: /var/log/ROLE_NAME
```

## Supported Platforms

This collection is tested and supported on:

- **Operating Systems**: RHEL/CentOS/Rocky Linux 8+, Ubuntu 20.04+, Debian 11+
- **Architectures**: x86_64, ARM64

## Prerequisites

### System Requirements

Ensure your target hosts meet these requirements:
- Supported operating system (see above)
- SSH access with sudo privileges
- Python 3.6 or later

## Development and Testing

### Local Development with Docker

This project includes Docker-based tooling for consistent development environments.

#### Prerequisites to locally develop the collection

- Docker installed and running
- Make utility

#### Available Commands

```bash
# Lint the collection using ansible-lint
make lint

# Build the Docker image for development
make build-image

# Run arbitrary ansible commands in the container
make ansible -- --version

# Clean up generated files
make clean
```

#### Docker Development Environment

The included `Dockerfile` provides a containerized environment with:

- Ubuntu 24.04 base
- Ansible and ansible-lint pre-installed
- Python 3 and pip
- All necessary development tools

To use the development environment:

```bash
# Build the development image
make build-image

# Run linting
make lint

# Interactive development session
docker run --rm -it -v $(PWD):/workdir -w /workdir ansible-toolbox bash
```

### Testing

#### Local Collection Testing

```bash
# Build the collection
ansible-galaxy collection build

# Install locally for testing
ansible-galaxy collection install NAMESPACE_NAME-COLLECTION_NAME-*.tar.gz --force

# Run the test playbook
ansible-playbook tests/test.yml
```

#### Continuous Integration

The project includes GitHub Actions workflows that:

- Run `ansible-lint` on all branches
- Test against multiple Ansible versions (5.x, 6.x, 7.x) with compatible Python versions
- Build and validate the collection
- Publish to Galaxy (main branch only)

### Linting

#### Using Docker (Recommended)

```bash
make lint
```

#### Using Local ansible-lint

```bash
# Install ansible-lint
pip install ansible-lint

# Run linting
ansible-lint
```

### Building and Publishing

#### Manual Build

```bash
# Build collection artifact
ansible-galaxy collection build

# Install for testing
ansible-galaxy collection install NAMESPACE_NAME-COLLECTION_NAME-*.tar.gz

# Manual publish (requires Galaxy API key)
ansible-galaxy collection publish NAMESPACE_NAME-COLLECTION_NAME-*.tar.gz --api-key YOUR_API_KEY
```

#### Automated Publishing

The collection is automatically published to Ansible Galaxy when:

1. Code is pushed to the `main` branch
2. All tests and linting pass
3. `GALAXY_API_KEY` secret is configured in GitHub repository settings

## Troubleshooting

### Common Issues

#### Permission Denied

Ensure the user has sudo privileges:

```bash
ansible-playbook -b -K your-playbook.yml
```

#### Package Installation Failed

Verify the package name is correct for your distribution:

```bash
# RHEL/CentOS/Rocky
dnf search PACKAGE_NAME

# Ubuntu/Debian
apt search PACKAGE_NAME
```

#### Service Failed to Start

Check service status and logs:

```bash
systemctl status SERVICE_NAME
journalctl -u SERVICE_NAME
```

### Debug Mode

Enable Ansible debug output:

```bash
ansible-playbook -vvv your-playbook.yml
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Run tests: `make lint`
5. Submit a pull request

### Development Workflow

```bash
# Clone your fork
git clone https://github.com/YOUR_USERNAME/REPOSITORY_NAME.git
cd REPOSITORY_NAME

# Create feature branch
git checkout -b feature/my-improvement

# Make changes and test
make lint
ansible-playbook tests/test.yml --syntax-check

# Commit and push
git commit -m "Add: my improvement"
git push origin feature/my-improvement
```

## License

MIT

## Author Information

AUTHOR_NAME - [GITHUB_URL](GITHUB_URL)