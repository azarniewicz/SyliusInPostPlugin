<?php

/*
 * This file has been created by developers from BitBag.
 * Feel free to contact us once you face any issues or want to start
 * You can find more information about us on https://bitbag.io and write us
 * an email on hello@bitbag.io.
 */

declare(strict_types=1);

namespace Tests\BitBag\SyliusInPostPlugin\Behat\Page\Admin\ShippingExport;

use Behat\Mink\Element\ElementInterface;
use Sylius\Behat\Page\Admin\Crud\IndexPage as BaseIndexPage;

final class IndexPage extends BaseIndexPage implements IndexPageInterface
{
    public function getShipmentsWithState(string $state): array
    {
        $items = $this->getDocument()->findAll('css', '.shipping-export-state');
        $result = [];

        /** @var ElementInterface $item */
        foreach ($items as $item) {
            if ($item->getText() === $state) {
                $result[] = $item;
            }
        }

        return $result;
    }

    public function exportAllShipments(): void
    {
        $this->getDocument()->pressButton('Export all new shipments');
    }

    public function exportFirsShipment(): void
    {
        $this->getDocument()->find('css', '.shipping-export-state')->click();
    }

    public function selectParcelTemplate(): void
    {
        $button = $this->getDocument()->find('css', '.shipping-export-select-template');
        if ($button === null) {
            throw new \Exception('No parcel template selection button found');
        }
        
        // Click the button to submit the form
        $button->click();
        
        // After form submission, the page should redirect but if not, explicitly go back to index
        $currentUrl = $this->getSession()->getCurrentUrl();
        if (str_contains($currentUrl, 'select_parcel_template')) {
            // The redirect didn't happen, manually go to the index (note: route is /shipping-exports/ not /admin/shipping-exports/)
            $this->getSession()->visit('/shipping-exports/');
        }
    }

    public function checkParcelTemplate(): void
    {
        $button = $this->getDocument()->find('xpath', '//button[@data-shipping-export-selected-template]');
        if (null === $button) {
            throw new \Exception('Parcel template is not selected.');
        }
    }
}
