cask "simplelog" do
  version "2.3.2"
  sha256 "feaa527c0fd6fa1c2a4d779385d1a6c05a5e86f2889791200116589651d759b7"

  url "https://github.com/simple-log-app/simplelog/releases/download/v#{version}/SimpleLog-macOS-arm64.dmg"
  name "SimpleLog"
  desc "Fast Material Design log viewer for CloudWatch, SSH, Docker, Vercel, GCP, Azure and local files"
  homepage "https://github.com/simple-log-app/simplelog"

  # The app replaces itself with its own updater.
  auto_updates true
  depends_on arch: :arm64

  app "SimpleLog.app"

  # The app is not notarized: drop the quarantine flag, or macOS can block it or run
  # it from a read-only copy that its own updater cannot replace.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/SimpleLog.app"]
  end

  zap trash: [
    "~/Library/Application Support/SimpleLog",
    "~/Library/Preferences/com.sindus.simplelog.plist",
    "~/Library/Caches/SimpleLog",
  ]
end
