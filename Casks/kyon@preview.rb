cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.62"
  sha256 arm:   "3736d75f2d2376fa9a8a030915dfd4811eba13667a3de8191a83985741126685",
         intel: "6284aff425c9db76a2fef42a6c26939439a7d521c9eab8857e1c9dbd3c8e0990"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.62/Kyon-#{version}-macos-#{arch}.dmg"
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
