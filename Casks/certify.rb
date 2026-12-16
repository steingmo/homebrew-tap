cask "certify" do
  version "4.3.0"
  sha256 "ac61ee2b16f4cae1bec424aa868481cea8fa97da9c2c2ccb3ba80a86f2769bb8"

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
