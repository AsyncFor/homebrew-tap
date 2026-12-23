cask "sharex" do
  arch arm: "arm64", intel: "x64"

  version "22.5.0.8"
  sha256 arm:   "07a5b0e3bc50c1cb6cea9888498b197a99956bc18134b5392c76b2166a51ab98",
         intel: "8b5b54839c9021727dbb78187b8d0abc9aff2b7f673a035b9c8585044fb180dd"

  url "https://github.com/AsyncFor/ShareOSX/releases/download/macos-v#{version}/ShareX-#{version}-macos-#{arch}.zip"
  name "ShareX"
  desc "Screen capture, screen recording and file sharing tool (unofficial build)"
  homepage "https://github.com/AsyncFor/ShareOSX"

  livecheck do
    url :url
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ShareX.app"

  # The app is signed ad hoc and not notarized, so Gatekeeper would refuse to
  # open it while it is marked as downloaded.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/ShareX.app"],
        writable_paths: ["ShareX.app"],
        writable_base:  :appdir
  end

  uninstall quit: "com.getsharex.ShareX"

  zap trash: [
    "~/Library/Application Support/ShareX",
    "~/Library/Caches/ShareX",
    "~/Library/Preferences/com.getsharex.ShareX.plist",
  ]

  caveats <<~EOS
    ShareX is not notarized by Apple. This cask removes the quarantine mark
    after installing, so macOS opens it without its usual check.

    ShareX's built-in screen recorder needs macOS 14 or newer.
    Settings and screenshots stay in ~/Documents/ShareX.
  EOS
end
