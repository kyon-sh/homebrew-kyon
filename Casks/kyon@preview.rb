cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.42"
  sha256 arm:   "f1b767f56fbd2956f5f8b6ed6d3e98ee4aa6010c75edc251e232204e225ddd0c",
         intel: "680071a695b639084591231ebf8b8727cc371933f1494705070d0947942b4907"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.42/Kyon-#{version}-macos-#{arch}.dmg"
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
