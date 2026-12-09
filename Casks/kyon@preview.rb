cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.41"
  sha256 arm:   "a0d4d45d5a79cb7728281141a35c990135e34aa96841a6f9f195063d0a86161e",
         intel: "655a01ac040d68873ae811c0bba254932af009a478a5a97f1c4d5841ec56cadf"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.41/Kyon-#{version}-macos-#{arch}.dmg"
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
