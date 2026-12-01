cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.31"
  sha256 arm:   "210e58c46d2b36f51aa5ca16cc4a71bc71c26b04bcd69942e501a4ecca261eab",
         intel: "129a544883bfaccc843708f344656a197ce0abfc686f725374ec89ec62e82f7e"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.31/Kyon-#{version}-macos-#{arch}.dmg"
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
