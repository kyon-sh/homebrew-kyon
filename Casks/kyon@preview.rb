cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.36"
  sha256 arm:   "115749cf887a4fca560e820626b501ce013710c0efec2f32b4cb4092c290a751",
         intel: "3957ff05a2505866098c574ade42b44423787e5be59d2002dc045fe6ff268113"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.36/Kyon-#{version}-macos-#{arch}.dmg"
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
