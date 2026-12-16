cask "certify" do
  version "4.5.0"
  sha256 "c6f0cd29ced9aee7e393a85fcc7911541fefe67571d2118659da6ed7fc18c13f"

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
