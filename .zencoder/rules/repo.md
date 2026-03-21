---
description: Repository Information Overview
alwaysApply: true
---

# SyliusInPostPlugin Information

## Summary
A Sylius plugin that enables InPost shipping integration. It allows exporting InPost shipments to external web API in Sylius platform based applications. Built on top of BitBag's ShippingExport abstraction layer, it supports both Parcel Lockers and Courier shipping methods.

## Structure
- **src/**: Core plugin code with API clients, controllers, entities, and services
- **tests/**: PHPUnit and Behat tests
- **features/**: Behat feature files for BDD testing
- **doc/**: Documentation including installation and usage guides
- **bin/**: Utility scripts
- **etc/**: Configuration files
- **spec/**: PHPSpec specifications

## Language & Runtime
**Language**: PHP
**Version**: ^8.0
**Framework**: Symfony (via Sylius ^1.12.0 or ^1.13.0 or ^2.0.0)
**Package Manager**: Composer
**Frontend**: JavaScript with Webpack Encore

## Dependencies
**Main Dependencies**:
- sylius/sylius: ~1.12.0 || ~1.13.0 || ~2.0.0
- bitbag/shipping-export-plugin: *

**Development Dependencies**:
- phpunit/phpunit: ^9.5
- phpspec/phpspec: ^7.0
- behat/behat: ^3.7
- symfony/webpack-encore-bundle: ^1.14
- friends-of-behat/symfony-extension: ^2.1

## Build & Installation
```bash
# Install dependencies
composer require bitbag/inpost-plugin

# Update database
bin/console doctrine:migrations:migrate
bin/console doctrine:migrations:diff
bin/console doctrine:migrations:migrate

# Install assets
bin/console assets:install
bin/console sylius:theme:assets:install

# Build frontend assets
yarn install
yarn encore dev
```

## Testing
**Frameworks**: PHPUnit, PHPSpec, Behat
**Test Location**: tests/, spec/, features/
**Configuration**: phpunit.xml.dist, phpspec.yml.dist, behat.yml.dist
**Run Command**:
```bash
vendor/bin/phpunit
vendor/bin/phpspec run
vendor/bin/behat
```

## Configuration
**Environment Variables**:
- BITBAG_INPOST_DEFAULT_PARCEL_TEMPLATE: Sets default parcel size ('small', 'medium', 'large')
- BITBAG_INPOST_DEFAULT_LABEL_TYPE: Sets default label type ('normal', 'A6')

**Gateway Configuration**:
- Requires InPost API access token and organization ID
- Supports multiple shipping methods (Parcel Lockers, Courier)
- Configurable insurance and cash on delivery options