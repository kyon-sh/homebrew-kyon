cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.46"
  sha256 arm:   "30deac64b714a529957604ed9612b16d1d2517aa2dbffdb241dd198ea7d9577d",
         intel: "64e4c2bbdcc75d9302768dfb46d9ec9596544150fbf48fe9ae935997308eb29a"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.46/Kyon-#{version}-macos-#{arch}.dmg"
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
