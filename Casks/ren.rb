cask "ren" do
  version "0.2.0"
  sha256 "0c02fce0a88f5bbc39feb3824e1e1276530d36ab024cbc290b47c1c9e38c7c6f"

  url "https://github.com/benjaminmishra/ren/releases/download/v#{version}/Ren-v#{version}-macos-universal.dmg"
  name "Ren"
  desc "Lightweight macOS cleaner with a SwiftUI interface and a Rust engine"
  homepage "https://ren.benjaminmishra.dev"

  livecheck do
    url "https://github.com/benjaminmishra/ren/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Ren.app"

  zap trash: [
    "~/Library/Application Support/Ren",
    "~/Library/Caches/com.ren.cleaner",
    "~/Library/Preferences/com.ren.cleaner.plist",
    "~/Library/Saved Application State/com.ren.cleaner.savedState",
  ]
end
