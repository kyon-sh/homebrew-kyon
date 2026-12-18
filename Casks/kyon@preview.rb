cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.55"
  sha256 arm:   "02b633feec2f904d9d7ebc37308cecf191b28a977d5746280d8090ca3d1c2377",
         intel: "454a65595e995458c95a88a2833ab639cfcbbb21b7a50a3dcca9b696fc7b8285"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.55/Kyon-#{version}-macos-#{arch}.dmg"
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
