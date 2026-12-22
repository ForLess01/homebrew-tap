cask "rulo" do
  version "0.2.0"
  sha256 "731e299c5766b9d2e385010cc0d7d143bd20d506c8b9de7f755a12972396599b"

  url "https://github.com/ForLess01/RULO/releases/download/v#{version}/RULO-macos-arm64.zip"
  name "RULO"
  desc "GPU-accelerated terminal for running AI coding agents side by side"
  homepage "https://github.com/ForLess01/RULO"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "RULO.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/RULO.app"], must_succeed: false
  end

  zap trash: [
    "~/.config/rulo",
    "~/.local/state/rulo",
    "~/Library/Preferences/dev.rendo.rulo.plist",
  ]

  caveats <<~EOS
    RULO is not notarized, so macOS may block its first launch. To allow it, run once:

      xattr -dr com.apple.quarantine "#{appdir}/RULO.app"

    After an upgrade, close the RULO window and open it again. Your sessions keep running.
  EOS
end
