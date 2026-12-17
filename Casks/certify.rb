cask "certify" do
  version "4.5.2"
  sha256 "e3e2ac2721cf5def9f3cc7fea68fed08b0f441cc2aee9c380fd279288c86be59"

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
