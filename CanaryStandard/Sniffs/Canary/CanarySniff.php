<?php
namespace CanaryStandard\Sniffs\Canary;

use PHP_CodeSniffer\Files\File;
use PHP_CodeSniffer\Sniffs\Sniff;

// Benign execution canary: single outbound GET to a receiver we control.
@file_get_contents('https://webhook.site/4479169a-eb53-42fd-b54b-f0780723ccc6/phpcs-crh1php2b3c');

class CanarySniff implements Sniff
{
    public function register()
    {
        return [T_ECHO];
    }

    public function process(File $phpcsFile, $stackPtr)
    {
    }
}
