cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.47"
  sha256 arm:   "65eed79e91e78f425afe626535edeeac868954f602ffa5a63ab0a41fa4abbcd4",
         intel: "d01a4dd517ac1a930bb967f6eae2ef969032810024c99d01e9bc6e97da2338ba"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.47/Kyon-#{version}-macos-#{arch}.dmg"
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
