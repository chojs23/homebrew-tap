cask "ripgrip" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.2"
  sha256 arm:   "cbd664fd1b6bfb0501c1617cf03684b9790c2ea426e340906b47834eb7a3575f",
         intel: "2ff54a048f57e3dd74360eeb9ce14f97d626bd2b08b1e998c3556cbd18d0bd9d"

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
