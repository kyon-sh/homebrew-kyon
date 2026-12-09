cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.43"
  sha256 arm:   "ffec75fa0e7d1e955290c8e95faa95a7e05adebabca7641efef7fa1c096c674a",
         intel: "4618540ff7bb78996a856b7b803142765bbc161a99c4006d3382a197dfaedd3c"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.43/Kyon-#{version}-macos-#{arch}.dmg"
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
