cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.32"
  sha256 arm:   "2cea8c93364d958148477f658bb7de607c3870198db055fb29e47c0eaea9cd7e",
         intel: "27cd8848d4e7a486cbf14e2659a40cf8702027339c2c6ea2cbd62b1d88f8cf9b"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.32/Kyon-#{version}-macos-#{arch}.dmg"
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
