cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.67"
  sha256 arm:   "3eb522ea7a01d76b5a4b3069e5e95bb1667d23aa1906dcf74ce6a01375af5065",
         intel: "f4a93cf7515ed2e22dd9e4daf0c57ea1bd3c5783a7ec126d755a56df0128c271"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.67/Kyon-#{version}-macos-#{arch}.dmg"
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
