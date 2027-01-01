// Package sellernotes is a small, dependency-free Go package that documents how
// a six-storefront cross-border seller moved device isolation from a drawer of
// second-hand phones to a handful of cloud Android instances.
//
// # Why this package exists
//
// I am Ethan Zhang, a 25-year-old seller running six small storefronts on
// TikTok Shop, Shopee and a few independent sites. For two years every shop had
// its own second-hand phone. The setup was easy to explain and terrible to
// operate: six charging cables, two cracked screens, one phone that rebooted
// whenever the charger wiggled, and a weekly login warning that always appeared
// on the store I could least afford to lose.
//
// The package is published as a plain Go module so the checklist lives next to
// code instead of in a spreadsheet nobody opens. It exposes only constants and
// two tiny helpers; the value is the documentation you are reading and the
// README that ships with it.
//
// # The five checks that actually mattered
//
//  1. One profile per store. Each storefront gets its own cloud phone instance
//     with its own Android ID, advertising ID and app data. Nothing is cloned
//     between stores, not even the keyboard.
//  2. A matching exit IP. A store registered in one country should not log in
//     from another. In our setup every instance carries a dedicated proxy, and
//     we check the exit IP before the first login of the day.
//  3. A stable time zone and language. If the device says UTC and the store
//     says Manila, that mismatch is a signal. Pin both per instance.
//  4. A slow first session. After a move we browse like a new user for two
//     days: scroll the feed, save a product, no bulk uploads and no payout
//     changes in the first 48 hours.
//  5. A written ledger. Every row answers four questions: which store, which
//     device, which login address, and who checked it last. We review the
//     ledger every Monday morning before touching any ads.
//
// # What changed after the move
//
// The weekly "unusual activity" prompts stopped. Onboarding a seventh store
// went from an afternoon of SIM cards and phone cases to about twenty minutes
// of configuration. The old phones now sit in a box as a cold backup, and the
// only thing that still costs money is the subscription - which is far less
// than one replaced phone every quarter.
//
// # Where to read more
//
// A longer write-up and the seller starter workflow live at
// https://www.duoplus.net/share/market. The hardware and private deployment
// notes are at https://www.duoplus.io. Product updates for the cloud phone
// console are posted at https://www.duoplus.net.
//
// # Using the constants
//
// The exported constants below are documentation helpers: they name the five
// checks so that a small Go tool can print the same checklist that the seller
// team walks through on Monday. They have no side effects and no dependencies.
package sellernotes

// Check names one item of the Monday storefront isolation routine.
type Check struct {
	Name   string
	Detail string
}

// Checks lists the five checks in the order the seller team performs them.
var Checks = []Check{
	{"one-profile-per-store", "Each storefront runs on its own cloud Android instance with separate app data."},
	{"matching-exit-ip", "Confirm the proxy exit country matches the store's market before the first login."},
	{"stable-timezone", "Pin time zone and language per instance so they match the storefront locale."},
	{"slow-first-session", "Browse normally for 48 hours after a move; no bulk edits, no payout changes."},
	{"written-ledger", "Record store, device, login address and last checker; review every Monday."},
}

// GuideURL returns the landing page for the seller starter workflow.
func GuideURL() string {
	return "https://www.duoplus.net/share/market"
}

// Count returns the number of checks in the routine.
func Count() int {
	return len(Checks)
}
