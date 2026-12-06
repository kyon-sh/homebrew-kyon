cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.38"
  sha256 arm:   "526ed97fe99ef2a591516274203852c54848e2dca6328d61e8481042b9c0b49d",
         intel: "60bc4d559b42eb4e6c14a1b9bd884a8f051f6d82ff2a5d8cad6631599942bc23"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.38/Kyon-#{version}-macos-#{arch}.dmg"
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
