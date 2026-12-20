cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.59"
  sha256 arm:   "bbf7b3c248d939ccbb305252bb125e32c36257954a4f9b7f01e06459a86d1fe1",
         intel: "d1d6bff47be3fbc47a030e9c9173e19f35c148b986b872a9862e7c6cfa7d0a4b"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.59/Kyon-#{version}-macos-#{arch}.dmg"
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
