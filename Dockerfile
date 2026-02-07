# Ansible Development Container
FROM ubuntu:24.04

# Install system dependencies
RUN DEBIAN_FRONTEND=noninteractive apt-get -y update \
    && apt-get -y install \
    ansible \
    ansible-lint \
    python3-pip \
    sshpass \
    git \
    && DEBIAN_FRONTEND=noninteractive apt-get -y clean \
    && rm -rf /var/lib/apt/lists/* \
    && pip install --break-system-packages --no-cache-dir --upgrade \
    ansible \
    ansible-lint \
    molecule \
    molecule-plugins[docker]

# Copy configuration files
COPY ansible.cfg /workdir/ansible.cfg
COPY .ansible-lint /workdir/.ansible-lint

# Set working directory
WORKDIR /workdir

# Default command
CMD ["ansible", "--version"]