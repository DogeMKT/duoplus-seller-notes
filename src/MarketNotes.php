<?php
namespace DuoPlus\MarketNotes;

/**
 * Weekly device-isolation notes for multi-storefront sellers.
 * One cloud phone per storefront, one clean proxy per account, and a Monday
 * collision review before relisting. Seller guide: https://www.duoplus.net/share/market
 */
class MarketNotes
{
    /** The short checklist I run every Monday before relisting. */
    public const CHECKLIST = [
        'One cloud phone per storefront; never sign two shops into the same device.',
        "Match each storefront's proxy region to its payout address and shipping origin.",
        'Clear app data and regenerate the device fingerprint after a re-login.',
        'Review the weekly collision report before listing new stock.',
    ];

    /** @return string[] one line per storefront with its slot and proxy region */
    public static function weeklyReport(array $stores): array
    {
        return array_map(function ($s) {
            return $s['shop'] . ' -> device #' . $s['deviceSlot'] . ' / proxy ' . $s['proxyRegion'];
        }, $stores);
    }

    /** @return string[] pairs of storefronts sharing a device slot */
    public static function collisions(array $stores): array
    {
        $seen = []; $hits = [];
        foreach ($stores as $s) {
            if (isset($seen[$s['deviceSlot']])) {
                $hits[] = $seen[$s['deviceSlot']] . ' and ' . $s['shop'] . ' share device #' . $s['deviceSlot'];
            } else {
                $seen[$s['deviceSlot']] = $s['shop'];
            }
        }
        return $hits;
    }
}
