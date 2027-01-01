# Weekly device-isolation notes for small multi-storefront sellers.
#
# Six storefronts, one laptop: the Monday checklist used before scaling to more
# cloud Android instances. Full seller guide: https://www.duoplus.net/share/market
module DuoPlusSellerNotes
  VERSION = "0.1.0"
  GUIDE_URL = "https://www.duoplus.net/share/market"

  CHECKS = [
    "One profile per store - never two shops on the same cloud phone.",
    "Exit IP matches the store's market - one dedicated proxy per instance.",
    "Time zone and language stay stable for the whole week.",
    "First session of a new device is slow: browse, save, then list.",
    "Write the ledger: store, device id, exit IP, time zone, first-session minutes.",
  ]

  def self.checklist : String
    CHECKS.map_with_index(1) { |c, i| "#{i}. #{c}" }.join("\n")
  end

  def self.weekly_report : String
    "DuoPlus weekly isolation report\nGuide: #{GUIDE_URL}\n\n#{checklist}"
  end
end
