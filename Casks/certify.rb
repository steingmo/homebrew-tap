cask "certify" do
  version "4.3.1"
  sha256 "f656ea477a4898bdb34563cf35e8d8395ee72f0235964e713dd72ea8101ed54f"

  url "https://github.com/steingmo/certify/releases/download/macos-#{version}/Certify.zip"
  name "Certify"
  desc "Let's Encrypt certificates with DNS-01 validation, PEM + PFX export"
  homepage "https://github.com/steingmo/certify"

  livecheck do
    url "https://raw.githubusercontent.com/steingmo/certify/main/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :ventura

  app "Certify.app"

  zap trash: [
    "~/Library/Application Support/Certify",
    "~/Library/Preferences/com.steingrimosa.certify.plist",
  ]
end
