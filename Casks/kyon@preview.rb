cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.40"
  sha256 arm:   "aef932491fd58a3ad6da900dc9a47a3e7759e723225389b8f12214225c4f26f7",
         intel: "77e0546cbdcc5a6f626339f5d097ebc9a554ffac5c020ee9234fc26dffd3ece9"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.40/Kyon-#{version}-macos-#{arch}.dmg"
  name "Kyon Preview"
  desc "Terminal with blocks, kept sessions and an agent beside every shell"
  homepage "https://kyon.sh"

  depends_on macos: :big_sur
  conflicts_with cask: "kyon"

  app "Kyon.app"

  zap trash: [
    "~/Library/Application Support/com.ryowave.kyon",
    "~/Library/Caches/com.ryowave.kyon",
    "~/Library/Logs/com.ryowave.kyon",
  ]
end
