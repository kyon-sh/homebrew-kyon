cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.66"
  sha256 arm:   "993fcce5afbbf9e891a2e031fa81fd8d8eb3b12e0dd0a823bc38a95ce2839d1c",
         intel: "565ed18e22c7c4fd33972fe23eea717121f042d76f246996a6d110ff2a3c75ec"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.66/Kyon-#{version}-macos-#{arch}.dmg"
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
