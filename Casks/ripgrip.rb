cask "ripgrip" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "8d80d440189c6addc8d77deda990d1b51d901e4de84fa905f8640f4b04de950d",
         intel: "0eb3eed9fd5a43dbf48baa5cf47fca3dc823d1be5fadacd1f7f978ce75d9f676"

  url "https://github.com/chojs23/ripgrip/releases/download/v#{version}/ripgrip-macos-#{arch}.dmg"
  name "ripgrip"
  desc "SQL and NoSQL database client"
  homepage "https://ripgrip.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "ripgrip.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/ripgrip.app"]
  end

  zap trash: [
    "~/Library/Application Support/ripgrip",
    "~/Library/Preferences/io.github.chojs23.ripgrip.plist",
  ]

  caveats <<~EOS
    ripgrip is not notarized by Apple. This cask removes the quarantine
    attribute, so macOS opens it without a warning.
  EOS
end
