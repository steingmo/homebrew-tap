cask "certify" do
  version "4.5.4"
  sha256 "4b8d99a5f63371e2bb30d020ca3cd95332724a418cd38990d716ee09e82cffb7"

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
