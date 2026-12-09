cask "kyon@preview" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.44"
  sha256 arm:   "611731ecef9c9598d74ca7f47ec7040a5491dbf0c6a2d8d9bfdc545af828bf54",
         intel: "cb475ee9d72e1e7030c6edebf5f62b925da814867b079461e5d532b661b9a571"

  url "https://github.com/kyon-sh/kyon/releases/download/kyon-v0.2.44/Kyon-#{version}-macos-#{arch}.dmg"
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
