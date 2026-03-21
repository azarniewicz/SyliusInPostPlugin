# Sylius InPost Plugin

Modern InPost shipping integration for Sylius 2.0+, based on BitBag SyliusInPostPlugin.

## Requirements

- PHP ^8.2
- Sylius ^2.0
- Symfony ^6.4 || ^7.1

## Features

- Full InPost API integration (shipment creation, label generation)
- Interactive geowidget for parcel locker selection with dynamic show/hide
- Support for both parcel lockers and courier services
- 9 service types (standard/express/pass-through)
- Shipping export workflow with label management
- Quick return integration
- Parcel template selection (3 sizes: small/medium/large)
- Cash on delivery (COD) support
- Phone number validation for Polish market
- Admin export grid with bulk operations
- Shipping method images

## Installation

```bash
composer require azarniewicz/inpost-plugin
```

Follow the [installation guide](doc/installation.md) for detailed setup instructions.

## Usage

See the [usage guide](doc/usage.md) for configuration and usage instructions.

## Credits

Based on [BitBag SyliusInPostPlugin](https://github.com/BitBagCommerce/SyliusInPostPlugin).

Modernized for Sylius 2.0+ with:
- Modern directory structure (assets/, config/, templates/, translations/)
- Twig Hooks instead of Sylius UI events
- Enhanced UX (geowidget visibility toggle)
- Direct EasyPack SDK integration
- PHP 8.2+ and strict type declarations
- Updated dependencies (Symfony 6.4/7.1, Twig 3.14)

## License

MIT License. See LICENSE file for details.
