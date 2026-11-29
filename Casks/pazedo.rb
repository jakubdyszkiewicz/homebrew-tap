# Written by script/pazedo/tap in github.com/jakubdyszkiewicz/pazedo.
cask "pazedo" do
  version "0.1.2"
  sha256 "c7ea4f198b994ad39b0650f708e98d5a8ab79cdf8098d96ff3817b108c41bcc3"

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
