cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.29"
  sha256 arm:   "23579ae68d6bc271a75fee6ea7b0a4ec16b616203dd1e6b2917cd34e346c45d8",
         intel: "1d2f8ee7f2b3c834ff01d52fd098738c9539d965651d3b57fdfaddae00eabfb1"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.29/Kyon-#{version}-macos-#{arch}.dmg"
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
