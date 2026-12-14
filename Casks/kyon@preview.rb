cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.49"
  sha256 arm:   "106d13b3ef7c88d7b4401f114b6b2e3a25d8f933617940d29f715e5f21ad97f8",
         intel: "601b0a997a39db971dcbcd3d2d761a4ab55de20891f47ee3c48bf9d1823b68f4"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.49/Kyon-#{version}-macos-#{arch}.dmg"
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
