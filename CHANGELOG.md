# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [v0.0.3] - 2025-12-19

### Added
- Created `web-app-module` for reusable application infrastructure.
- Organized module resources into functional files: `compute.tf`, `database.tf`, `dns.tf`, `networking.tf`, and `storage.tf`.
- Updated `test/main.tf` to demonstrate multi-instance deployment (`web_app_1` and `web_app_2`) using the local module.
- Integrated **Husky** and **Commitlint** to enforce Conventional Commits.
- Added `.husky/GIT_CONVENTION.md` to document commit message standards.
- Added `.antigravity/rules.md` and `GEMINI.md` to strictly define Git commit formatting for AI tools.
- Added `node_modules/` to `.gitignore`.
- Added a `test` script to `package.json` to perform `terraform fmt` checks.

## [v0.0.2] - 2025-12-19

### Added
- Added `variables.tf` to parameterize the infrastructure (Region, AMI, Instance types, DB credentials).
- Added `outputs.tf` to display EC2 public IPs and RDS endpoint.
- Added `terraform.tfvars` and `terraform.tfvars.example` for better configuration management.

### Changed
- Refactored `main.tf` in the `test` environment to use variables instead of hardcoded values.
- Improved resource tagging and naming consistency.

## [v0.0.1] - 2025-12-18

### Added
- Initial project structure with `bootstrap` and `test` environments.
- Support for dynamic Ubuntu 24.04 LTS AMI retrieval using AWS data sources.
- EC2 instance configurations for web application servers.
- S3 bucket configuration for data storage.
- RDS PostgreSQL instance setup.
- Security group rules for HTTP access.
- Standard `.gitignore` for Terraform developments.
- Project documentation with `CHANGELOG.md`.
