# Written by script/pazedo/tap in github.com/jakubdyszkiewicz/pazedo.
cask "pazedo" do
  version "0.1.5"
  sha256 "721900e5f2491b6caa5a5d50498ff3c40d81b6f708c9c1e6b1ed6e54bf8e0a80"

  url "https://github.com/jakubdyszkiewicz/pazedo/releases/download/pazedo-v#{version}/Pazedo-#{version}-macos-aarch64.zip"
  name "Pazedo"
  desc "Zed fork that is a client for Paseo's agents and terminals"
  homepage "https://github.com/jakubdyszkiewicz/pazedo"

  livecheck do
    url :url
    regex(/^pazedo-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Pazedo.app"

  # The app is ad-hoc signed and not notarized, so Gatekeeper would refuse the quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Pazedo.app"]
  end

  zap trash: [
    "~/.config/pazedo",
    "~/Library/Application Support/Pazedo",
    "~/Library/Caches/Pazedo",
    "~/Library/Logs/Pazedo",
    "~/Library/Saved Application State/dev.pazedo.Pazedo.savedState",
  ]
end
