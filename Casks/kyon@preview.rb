cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.34"
  sha256 arm:   "fc3e1505abae707af859f0fe7a573982996957e92bbc253d0e65dccc4aad5958",
         intel: "59aad2222c027612123605008898b30bfe9f80320dbe72d004dcf2ada7940685"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.34/Kyon-#{version}-macos-#{arch}.dmg"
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
