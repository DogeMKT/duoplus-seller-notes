import XCTest
@testable import DuoPlusMarketNotes

final class DuoPlusMarketNotesTests: XCTestCase {
    func testCollisionDetectsSharedSlot() {
        let stores = [
            DuoPlusMarketNotes.Storefront(shop: "shop-us", deviceSlot: 1, proxyRegion: "US-East"),
            DuoPlusMarketNotes.Storefront(shop: "shop-uk", deviceSlot: 1, proxyRegion: "UK-London"),
        ]
        XCTAssertEqual(DuoPlusMarketNotes.collisions(in: stores).count, 1)
        XCTAssertEqual(DuoPlusMarketNotes.weeklyReport(for: stores).count, 2)
    }

    func testCleanIsolationHasNoCollisions() {
        let stores = [
            DuoPlusMarketNotes.Storefront(shop: "shop-us", deviceSlot: 1, proxyRegion: "US-East"),
            DuoPlusMarketNotes.Storefront(shop: "shop-uk", deviceSlot: 2, proxyRegion: "UK-London"),
        ]
        XCTAssertTrue(DuoPlusMarketNotes.collisions(in: stores).isEmpty)
        XCTAssertEqual(DuoPlusMarketNotes.checklist.count, 4)
    }
}
