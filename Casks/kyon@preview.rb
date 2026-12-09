cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.45"
  sha256 arm:   "907f1de767f557bf3c012e6d6913f10748aea421f2c8387857093a3aefd6765a",
         intel: "a954d763a7a40173fc0a55816b38ba3794470fc45a7461edfeff6686dceed1c7"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.45/Kyon-#{version}-macos-#{arch}.dmg"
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
