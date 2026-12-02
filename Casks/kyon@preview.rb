cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.37"
  sha256 arm:   "723766a753ef7e0b30ac1c857d53c21758dfe9b390bb7ea5cd4dd93368a406d8",
         intel: "ffea0aa12d9cb758beccedd4505efd610baa37fb591f7707784ebfc7948a7ff1"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.37/Kyon-#{version}-macos-#{arch}.dmg"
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
