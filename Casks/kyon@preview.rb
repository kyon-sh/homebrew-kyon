cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.65"
  sha256 arm:   "81ad7aadc1ded26a3828518bbc5353d95611dda6bb3dc134f68d4dc0dfdbe781",
         intel: "9c14a9b8a32cfe22c021f0d2823a2df1e5cfd1059985bee25e4100c174c8ae0f"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.65/Kyon-#{version}-macos-#{arch}.dmg"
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
