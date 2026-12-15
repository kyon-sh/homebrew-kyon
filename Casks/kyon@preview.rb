cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.52"
  sha256 arm:   "0dbe6c64d43c9268f9edd4e57c9134caed8f305c06feb5510ef757bd03aacb77",
         intel: "32c1ecdbd4190f013da1551f878279ac5559807d2185167a8e274668c1daef95"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.52/Kyon-#{version}-macos-#{arch}.dmg"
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
