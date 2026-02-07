# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial collection structure
- Basic ROLE_NAME role implementation
- CI/CD pipeline with GitHub Actions
- Docker development environment
- Comprehensive documentation

### Changed
- Converted from standalone role to collection format

### Deprecated

### Removed

### Fixed

### Security

## Template Instructions

When creating a new collection from this template:

1. **Replace all placeholder values:**
   - `NAMESPACE_NAME`: Your namespace (e.g., `mycompany`)
   - `COLLECTION_NAME`: Your collection name (e.g., `infrastructure`)
   - `ROLE_NAME`: Your role name (e.g., `webserver`)
   - `AUTHOR_NAME`: Your name
   - `GITHUB_USERNAME`: Your GitHub username
   - `REPOSITORY_NAME`: Your repository name
   - `COLLECTION_DESCRIPTION`: Description of your collection
   - `ROLE_DESCRIPTION`: Description of your role

2. **Update version information:**
   - Update version in `galaxy.yml`
   - Create appropriate changelog entries
   - Tag releases appropriately

3. **Configure GitHub repository:**
   - Add `GALAXY_API_KEY` secret for automated publishing
   - Enable GitHub Actions
   - Protect main branch

[Unreleased]: https://github.com/GITHUB_USERNAME/REPOSITORY_NAME/compare/v1.0.0...HEAD