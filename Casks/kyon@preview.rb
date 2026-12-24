cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.64"
  sha256 arm:   "d26840842d149f9721b46821c6ea2dbd0714e05e67d149acafa19724e7082e77",
         intel: "1939817b80b8aaef940ccd6e77f06f10a20a6b447575d035e58168fe9ffb6076"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.64/Kyon-#{version}-macos-#{arch}.dmg"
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
