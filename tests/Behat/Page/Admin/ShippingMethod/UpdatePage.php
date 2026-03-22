<?php

/*
 * This file has been created by developers from BitBag.
 * Feel free to contact us once you face any issues or want to start
 * You can find more information about us on https://bitbag.io and write us
 * an email on hello@bitbag.io.
 */

declare(strict_types=1);

namespace Tests\BitBag\SyliusInPostPlugin\Behat\Page\Admin\ShippingMethod;

use Sylius\Behat\Page\Admin\ShippingMethod\UpdatePage as BaseUpdatePage;
use Webmozart\Assert\Assert;

final class UpdatePage extends BaseUpdatePage implements UpdatePageInterface
{
    public function attachFile(string $path): void
    {
        $filesPath = $this->getParameter('files_path');

        Assert::notEmpty($filesPath);

        $document = $this->getDocument();

        // Try multiple possible field names for the image file input
        $fieldNames = [
            'sylius_shipping_method[image][file]',
            'sylius_shipping_method_image_file',
            'bitbag_inpost_shipping_method_image_file',
        ];

        foreach ($fieldNames as $fieldName) {
            try {
                $document->attachFileToField($fieldName, $filesPath . $path);
                return;
            } catch (\Exception $e) {
                continue;
            }
        }

        // If none worked, try finding by CSS selector
        $fileInput = $document->find('css', 'input[type="file"][name*="image"]');
        if ($fileInput !== null) {
            $fileInput->attachFile($filesPath . $path);
            return;
        }

        throw new \RuntimeException('Could not find image file input field');
    }

    public function saveChanges(): void
    {
        $saveButton = $this->getDocument()->find('css', '[data-test-update-changes-button]');
        if ($saveButton !== null) {
            $saveButton->click();
            return;
        }
        
        // Fallback for older Sylius versions
        $this->getDocument()->pressButton('sylius_save_changes_button');
    }
}
