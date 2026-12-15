cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.51"
  sha256 arm:   "ed9c974bf70cd47c12e17433a3243f9a332187b4485d19863ac0ef6494b67c50",
         intel: "8233dcfac7cf246216f63cbdc42a54b17ebdba4f3396a747db8453ea0f7fde12"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.51/Kyon-#{version}-macos-#{arch}.dmg"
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
