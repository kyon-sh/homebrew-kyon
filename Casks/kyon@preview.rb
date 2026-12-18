cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.54"
  sha256 arm:   "c060e00656f85ef9e84cc6e4eb57483eb3a22d865f5d26e13808bd3b818eb78c",
         intel: "c572e5d075614e5cfe6c69d1466a0e23dfa68a5d4c4903db0bbfbcf0c85908f8"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.54/Kyon-#{version}-macos-#{arch}.dmg"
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
