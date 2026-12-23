cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.60"
  sha256 arm:   "7a3b814a061a5655e799c8e107be1d928ee136e2f531f41adcb9dce9435d7337",
         intel: "89dab5b70e78a0cd5b9fc22149c2135574be43043f677feb10777ee669911b8b"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.60/Kyon-#{version}-macos-#{arch}.dmg"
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
