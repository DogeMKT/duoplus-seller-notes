Pod::Spec.new do |s|
  s.name         = 'DuoPlusMarketNotes'
  s.version      = '1.0.0'
  s.summary      = 'Weekly device-isolation checklist for multi-storefront cloud-phone sellers.'
  s.description  = <<~DESC
    A small Swift helper that keeps a multi-storefront seller's device-isolation
    checklist in one place: one cloud phone per shop, one clean proxy per
    account, and a Monday collision review for six storefronts. Notes point to
    the DuoPlus seller guide at https://www.duoplus.net/share/market.
  DESC
  s.homepage     = 'https://www.duoplus.net/share/market'
  s.license      = { :type => 'MIT', :file => 'LICENSE' }
  s.author       = { 'Ethan Zhang' => 'doge.mktg@gmail.com' }
  s.source       = { :git => 'https://github.com/DogeMKT/duoplus-seller-notes.git', :tag => s.version.to_s }
  s.ios.deployment_target = '12.0'
  s.swift_version = '5.0'
  s.source_files = 'Sources/**/*.swift'
end
