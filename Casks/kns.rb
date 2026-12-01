cask "kns" do
  version "1.0.14"
  sha256 "ef284a5875251066d60b5d583f24fa18f7f75b68e548be789304befcc0dca103"

  url "https://github.com/Cmoen11/kns/releases/download/v#{version}/kns_#{version}_aarch64.dmg"
  name "kns"
  desc "Keyboard-first Kubernetes desktop app"
  homepage "https://github.com/Cmoen11/kns"

  livecheck do
    url :url
    strategy :github_latest
  end

  # the app updates itself from GitHub Releases
  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "kns.app"
  binary "#{appdir}/kns.app/Contents/MacOS/kns-mcp"

  zap trash: [
    "~/Library/Application Support/no.sixm.kns",
    "~/Library/Caches/no.sixm.kns",
    "~/Library/Saved Application State/no.sixm.kns.savedState",
    "~/Library/WebKit/no.sixm.kns",
  ]
end
