cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.30"
  sha256 arm:   "d7212a15a22d8c1d038e89c474f6b4a7ff20bac584dc5d404ddbeec6ded8d411",
         intel: "54bbbdf76662d15a0f5f1a4bdb385f72b555f0d1f5b9143234985c4a61339826"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.30/Kyon-#{version}-macos-#{arch}.dmg"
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
