cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.53"
  sha256 arm:   "0e4167f5fd6757a2a8ef54ce126cc6c65ddc41a57e1e4151b9e79d8e338bc898",
         intel: "164cec15c2c2a122fd2999eaf9de9c23422e47a4db27476540e561252d39c273"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.53/Kyon-#{version}-macos-#{arch}.dmg"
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
