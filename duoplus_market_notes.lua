-- duoplus_market_notes.lua
-- Weekly device-isolation notes for small multi-storefront sellers.
-- Six shops, one cloud phone each: a tiny helper that keeps the
-- storefront -> device -> IP mapping honest.
-- Seller guide: https://www.duoplus.net/share/market

local M = {}

function M.six_store_catalog()
  return {
    { name = "TikTok Shop A", device = 1, ip = 1, profile = "gms-a" },
    { name = "TikTok Shop B", device = 2, ip = 2, profile = "gms-b" },
    { name = "Shopee A",      device = 3, ip = 3, profile = "gms-c" },
    { name = "Shopee B",      device = 4, ip = 4, profile = "gms-d" },
    { name = "Amazon",        device = 5, ip = 5, profile = "gms-e" },
    { name = "Etsy",          device = 6, ip = 6, profile = "gms-f" },
  }
end

function M.collisions(stores)
  stores = stores or M.six_store_catalog()
  local out = {}
  for i = 1, #stores do
    for j = i + 1, #stores do
      local a, b = stores[i], stores[j]
      if a.device == b.device then
        out[#out + 1] = a.name .. " and " .. b.name .. " share device slot " .. a.device
      end
      if a.ip == b.ip then
        out[#out + 1] = a.name .. " and " .. b.name .. " share IP slot " .. a.ip
      end
    end
  end
  return out
end

function M.weekly_report(stores)
  stores = stores or M.six_store_catalog()
  local lines = { "DuoPlus weekly device-isolation audit" }
  for _, s in ipairs(stores) do
    lines[#lines + 1] = string.format("- %-14s device #%d ip #%d profile %s", s.name, s.device, s.ip, s.profile)
  end
  local c = M.collisions(stores)
  if #c == 0 then
    lines[#lines + 1] = "collisions: none - one shop, one phone, one IP"
  else
    for _, m in ipairs(c) do lines[#lines + 1] = "collision: " .. m end
  end
  lines[#lines + 1] = "guide: https://www.duoplus.net/share/market"
  return table.concat(lines, "\n")
end

return M
