cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.58"
  sha256 arm:   "1548b334cf97f5eca9ce0bc6d83b11c7c1626b4ef60ab9f809188d4e04963491",
         intel: "2aa9ee01ba0a0a52149c3c13f3fb8ff0dd02d768321cbde387ce08a177a5dfdc"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.58/Kyon-#{version}-macos-#{arch}.dmg"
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
