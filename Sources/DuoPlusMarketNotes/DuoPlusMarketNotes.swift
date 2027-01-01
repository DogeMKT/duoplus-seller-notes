import Foundation

/// Weekly device-isolation notes for multi-storefront sellers.
///
/// One cloud phone per storefront, one clean proxy per account, and a Monday
/// collision review. Seller guide: https://www.duoplus.net/share/market
public struct DuoPlusMarketNotes {

    /// A single storefront mapped to its own device slot and proxy region.
    public struct Storefront {
        public let shop: String
        public let deviceSlot: Int
        public let proxyRegion: String

        public init(shop: String, deviceSlot: Int, proxyRegion: String) {
            self.shop = shop
            self.deviceSlot = deviceSlot
            self.proxyRegion = proxyRegion
        }
    }

    /// The short checklist I run every Monday before relisting.
    public static let checklist: [String] = [
        "One cloud phone per storefront; never sign two shops into the same device.",
        "Match each storefront's proxy region to its payout address and shipping origin.",
        "Clear app data and regenerate the device fingerprint after a re-login.",
        "Review the weekly collision report before listing new stock.",
    ]

    /// Returns one line per storefront with its slot and proxy region.
    public static func weeklyReport(for stores: [Storefront]) -> [String] {
        return stores.map { store in
            "\(store.shop) -> device #\(store.deviceSlot) / proxy \(store.proxyRegion)"
        }
    }

    /// Finds two storefronts that share a device slot; empty means all clean.
    public static func collisions(in stores: [Storefront]) -> [String] {
        var seen = [Int: String]()
        var hits = [String]()
        for store in stores {
            if let other = seen[store.deviceSlot] {
                hits.append("\(other) and \(store.shop) share device #\(store.deviceSlot)")
            } else {
                seen[store.deviceSlot] = store.shop
            }
        }
        return hits
    }
}
