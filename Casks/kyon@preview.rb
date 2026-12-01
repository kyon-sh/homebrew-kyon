cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.33"
  sha256 arm:   "2233139e6594cb4914d5647bb398977d7ae6a204e10e2be67cb8768bdfc0e985",
         intel: "d6fe4649aa707ea3f6db485d1069ffb3c7babcb19ef466ba812e194160fab663"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.33/Kyon-#{version}-macos-#{arch}.dmg"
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
