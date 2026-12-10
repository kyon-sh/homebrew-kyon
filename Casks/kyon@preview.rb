cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.48"
  sha256 arm:   "5a300d38367fbbe00b478dd26c6740f4f982491421ed20623e052d17a96d88bc",
         intel: "ad04bc9ea5d41d8e3760fef24be431d2ebcb4b1c862ac19b96ead1a62ef63b1a"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.48/Kyon-#{version}-macos-#{arch}.dmg"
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
