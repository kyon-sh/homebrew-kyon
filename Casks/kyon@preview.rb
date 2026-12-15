cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.50"
  sha256 arm:   "1507cda97a6d398c1a83618f3c337f25324024c4655c4c83130c859eff39b29c",
         intel: "fc13c0279f780a3b9087b9910fe8369eaf422f3e522ad282d632367f171be383"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.50/Kyon-#{version}-macos-#{arch}.dmg"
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
