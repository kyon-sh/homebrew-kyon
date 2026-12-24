cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.63"
  sha256 arm:   "d9a6fd8e5bf289f12e75ae7ddf20b1867f7c211547fc8fdea9b33081fd27f882",
         intel: "42b89ad5e014c016bb208cee3b3daf27796302b32caed4e5c070d95a7faa552a"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.63/Kyon-#{version}-macos-#{arch}.dmg"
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
