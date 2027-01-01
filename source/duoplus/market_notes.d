module duoplus.market_notes;

private import std.conv : to;

/// Weekly device-isolation notes for multi-storefront sellers.
/// One cloud phone per storefront, one clean proxy per account, and a Monday
/// collision review before relisting. Seller guide: https://www.duoplus.net/share/market
struct Storefront {
    string shop;
    int deviceSlot;
    string proxyRegion;
}

/// The short checklist I run every Monday before relisting.
immutable string[] checklist = [
    "One cloud phone per storefront; never sign two shops into the same device.",
    "Match each storefront's proxy region to its payout address and shipping origin.",
    "Clear app data and regenerate the device fingerprint after a re-login.",
    "Review the weekly collision report before listing new stock."
];

/// Returns one line per storefront with its slot and proxy region.
string[] weeklyReport(Storefront[] stores) {
    string[] lines;
    foreach (s; stores) {
        lines ~= s.shop ~ " -> device #" ~ s.deviceSlot.to!string ~ " / proxy " ~ s.proxyRegion;
    }
    return lines;
}

/// Finds two storefronts that share a device slot; empty means all clean.
string[] collisions(Storefront[] stores) {
    int[string] seen;
    string[] hits;
    foreach (s; stores) {
        if (s.deviceSlot in seen) {
            hits ~= seen[s.deviceSlot] ~ " and " ~ s.shop ~ " share device #" ~ s.deviceSlot.to!string;
        } else {
            seen[s.deviceSlot] = s.shop;
        }
    }
    return hits;
}

