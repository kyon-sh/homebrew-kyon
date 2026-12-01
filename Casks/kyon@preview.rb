cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.35"
  sha256 arm:   "771435369c86ee86ee07c8c65583c5f336b72f46a7b5690a73068702bf1ccf23",
         intel: "07074a8d9ee1b261782ab71d218f347064d882945e27c49ac5f3deb8271675de"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.35/Kyon-#{version}-macos-#{arch}.dmg"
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
