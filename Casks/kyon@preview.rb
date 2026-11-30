cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.28"
  sha256 arm:   "0ed07125f849d15c5437cd7d4078f5dd61bec6b978bd7e9b0829205f9ea1bb4d",
         intel: "1c2fd5bb2a2afaffdcff5afe2d3861ad160185ca0f562ebcb21af7828a64ceab"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.28/Kyon-#{version}-macos-#{arch}.dmg"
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
