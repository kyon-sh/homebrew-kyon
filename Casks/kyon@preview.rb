cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.39"
  sha256 arm:   "ec96bf53978a839da94bdd93a395cf374fb4a4247c409b30e8c77a5bdf0f1fe8",
         intel: "c0e653cb7e7dbaff0f5e91ba3013315a5c96a1b0f3a6d5299ab65d3240191467"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.39/Kyon-#{version}-macos-#{arch}.dmg"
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
